From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Proxies to Bypass Censorship
Date: Sat, 10 Feb 2024 13:18:00 +0000
Message-ID: <287770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287770
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Proxies to Bypass Censorship

This often represents proxy software with traffic encryption and obfuscation features, which are employed to bypass network restrictions and safeguard privacy. Unlike typical proxy/VPN services, software of this kind strives to disguise the traffic it proxies as normal traffic, aiming to evade detection by various packet inspection technologies.

Note: Although some packages have been added, related modules may still be missing.

## Core (Protocol Implementation)
- [x] [xray-core](https://github.com/XTLS/Xray-core)
- [x] [clash-meta](https://github.com/MetaCubeX/Clash.Meta)
- [x] [sing-box](https://sing-box.sagernet.org/)
- [ ] [trojan-go](https://github.com/p4gefau1t/trojan-go)
- [ ] [naiveproxy](https://github.com/klzgrad/naiveproxy)
- [x] [moproxy](https://github.com/sorz/moproxy) https://github.com/NixOS/nixpkgs/pull/295233
- [x] [bepass](https://github.com/bepass-org/bepass) https://github.com/NixOS/nixpkgs/pull/295227
- [x] [tuic](https://github.com/EAimTY/tuic/tree/dev) (archived, finding another fork)
- [x] [gost](https://github.com/ginuerzh/gost)
- [x] [hysteria](https://github.com/apernet/hysteria)

## Clients:
- [x] [shadowsocks-rust](https://github.com/shadowsocks/shadowsocks-rust)
- [ ] [hiddify-next](https://github.com/hiddify/hiddify-next) https://github.com/NixOS/nixpkgs/pull/303085
- [ ] [outline-client](https://github.com/Jigsaw-Code/outline-client)
- [ ] [shadowsocksr-native](https://github.com/ShadowsocksR-Live/shadowsocksr-native)
- [ ] [v2ray-desktop](https://github.com/Dr-Incognito/V2Ray-Desktop)
- [x] [qv2ray](https://github.com/Qv2ray/Qv2ray)
- [x] [v2raya](https://github.com/v2rayA/v2rayA)
- [x] [nekoray](https://github.com/Matsuridayo/nekoray) https://github.com/NixOS/nixpkgs/pull/300794
- [ ] [xray-knife](https://github.com/lilendian0x00/xray-knife)
- [x] [dae](https://github.com/daeuniverse/dae)
- [ ] [daed](https://github.com/daeuniverse/daed)
- [x] [clash-verge](https://github.com/zzzgydi/clash-verge)
- [ ] [clash-for-flutter](https://github.com/mapleafgo/clash-for-flutter)
- [x] [clash-nyanpasu](https://github.com/keiko233/clash-nyanpasu) https://github.com/NixOS/nixpkgs/pull/281360
- [x] [gg](https://github.com/mzz2017/gg) https://github.com/NixOS/nixpkgs/pull/295222
- [ ] [furious](https://github.com/LorenEteval/Furious)

## Servers:
- [ ] [outline-server](https://github.com/Jigsaw-Code/outline-server)
- [ ] [xray-ui](https://github.com/qist/xray-ui)
- [ ] [x-ui](https://github.com/alireza0/x-ui)
- [x] [prometheus-v2ray-exporter](prometheus-v2ray-exporter)
- [ ] [trojan (webui)](https://github.com/Jrohy/trojan)

---

If you have similar projects that should be added to this table, feel free to comment below.

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287770
