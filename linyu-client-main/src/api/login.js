const SERVICE_URL = "http://127.0.0.1:9200";

// 用浏览器原生 fetch 代替 Tauri HTTP 插件
function nativeFetch(url, options = {}) {
    return fetch(url, {
        method: options.method || 'GET',
        headers: {
            'Content-Type': 'application/json; charset=utf-8',
        },
        body: options.body || null,
    }).then(async res => {
        if (res.ok) {
            return res.json();
        } else {
            throw new Error('请求失败: ' + res.status);
        }
    });
}

export default {
    login(param) {
        return nativeFetch(SERVICE_URL + "/v1/api/login", {
            method: 'POST',
            body: JSON.stringify(param),
        });
    },
    publicKey() {
        return nativeFetch(SERVICE_URL + "/v1/api/login/public-key")
    },
};
