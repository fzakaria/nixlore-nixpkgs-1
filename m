From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Fri, 16 Feb 2024 12:07:56 +0000
Message-ID: <271493.c1948272868@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#issuecomment-1948272868
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @lcscosta and @kirillrdy.

Here's the x86_64-linux -> aarch64-linux diff:
```diff
diff '--color=auto' -r /nix/store/ggnzrp25am692b887qcidb5bb7qbc6x2-en-croissant-pnpm-deps-0.8.0/v3/files/05/eaedbfcc4e89510bcf9ada0761655c33cab7e9bde0c4372600dfb156eba8da4b53df94136135f062a32cac3e7775db7983ea835a73c90286b2bcdbc3ea4f6b-index.json /nix/store/s8xvcm8n4dk2qi6p4hrpcr07k0sx1wkr-en-croissant-pnpm-deps-0.8.0/v3/files/05/eaedbfcc4e89510bcf9ada0761655c33cab7e9bde0c4372600dfb156eba8da4b53df94136135f062a32cac3e7775db7983ea835a73c90286b2bcdbc3ea4f6b-index.json
60c60
<     "linux-x64-node-v18-{\"/@fortawesome/fontawesome-common-types/6.4.0\":{}}": {
---
>     "linux-arm64-node-v18-{\"/@fortawesome/fontawesome-common-types/6.4.0\":{}}": {
diff '--color=auto' -r /nix/store/ggnzrp25am692b887qcidb5bb7qbc6x2-en-croissant-pnpm-deps-0.8.0/v3/files/1c/d8a2d77db17e89a0e50559c341f05d7a4ddb6b3b5411d006ff4278ebbdb5f26786c59035dda5993362f024ab9f0e41fb960e9b3bb55283c0cb1697b09e9181-index.json /nix/store/s8xvcm8n4dk2qi6p4hrpcr07k0sx1wkr-en-croissant-pnpm-deps-0.8.0/v3/files/1c/d8a2d77db17e89a0e50559c341f05d7a4ddb6b3b5411d006ff4278ebbdb5f26786c59035dda5993362f024ab9f0e41fb960e9b3bb55283c0cb1697b09e9181-index.json
30c30
<     "linux-x64-node-v18-{}": {
---
>     "linux-arm64-node-v18-{}": {
diff '--color=auto' -r /nix/store/ggnzrp25am692b887qcidb5bb7qbc6x2-en-croissant-pnpm-deps-0.8.0/v3/files/4c/a151a7d4f1ac90dd4567d2b12111284a2f9babf7d221e7ae395c1a12c13ad45e136f18a755520517cedc64da385328c6c35eaf1e138eb8734ae99af616bcdd-index.json /nix/store/s8xvcm8n4dk2qi6p4hrpcr07k0sx1wkr-en-croissant-pnpm-deps-0.8.0/v3/files/4c/a151a7d4f1ac90dd4567d2b12111284a2f9babf7d221e7ae395c1a12c13ad45e136f18a755520517cedc64da385328c6c35eaf1e138eb8734ae99af616bcdd-index.json
40c40
<     "linux-x64-node-v18-{\"/@esbuild/linux-arm64/0.17.6\":{},\"/@esbuild/linux-x64/0.17.6\":{}}": {
---
>     "linux-arm64-node-v18-{\"/@esbuild/linux-arm64/0.17.6\":{},\"/@esbuild/linux-x64/0.17.6\":{}}": {
52c52
<         "integrity": "sha512-20Aodjh/lyF1R1hZL2+UgmNTJFYS2QjdX2xzq+tfpAoUXFy3xAP9eXjU6k9TnYwo3/UUrGf1/3iJZQv0UgmjCQ==",
---
>         "integrity": "sha512-RKT4I4swW4DYYbzIMS7anpJ9G4YErmoIi498d4bFY8E4xTeyQp6mtzwpzS0OtKXeY7Kn2TcJTvLiFXXkLqvOTw==",
54c54
<         "size": 8994816
---
>         "size": 8323072
diff '--color=auto' -r /nix/store/ggnzrp25am692b887qcidb5bb7qbc6x2-en-croissant-pnpm-deps-0.8.0/v3/files/71/eab1a1e754adc6b287b63b657e8d75b6c3cc644e8b2541802e0fae225384129254f5a79c51d90247c8d65253f101643b01f8a8e4b6489912e30be91a5f01a4-index.json /nix/store/s8xvcm8n4dk2qi6p4hrpcr07k0sx1wkr-en-croissant-pnpm-deps-0.8.0/v3/files/71/eab1a1e754adc6b287b63b657e8d75b6c3cc644e8b2541802e0fae225384129254f5a79c51d90247c8d65253f101643b01f8a8e4b6489912e30be91a5f01a4-index.json
40c40
<     "linux-x64-node-v18-{\"/@esbuild/linux-arm64/0.18.20\":{},\"/@esbuild/linux-x64/0.18.20\":{}}": {
---
>     "linux-arm64-node-v18-{\"/@esbuild/linux-arm64/0.18.20\":{},\"/@esbuild/linux-x64/0.18.20\":{}}": {
52c52
<         "integrity": "sha512-VhbLe+ls+gVl6qq+U5OjKNAJP/0019tO9M0eFdaBiwSrwAq0Hv3jNjq3MYAqDGo1yzl59eh9CDRzShH80qPDRw==",
---
>         "integrity": "sha512-1YG98Tqp0Je/JnIVh8CNiw7IYikWAd0iQAiAuV1MrSZs5ZIrvSGElgEkDwH70yp3VKWlWQp1pRRX1/93qYYgzg==",
54c54
<         "size": 9347072
---
>         "size": 8650752
diff '--color=auto' -r /nix/store/ggnzrp25am692b887qcidb5bb7qbc6x2-en-croissant-pnpm-deps-0.8.0/v3/files/92/eb4f7911969bc579765b453f5cc68d038403368b663e12b5d4215956677c6142bc03d5bc787caa4e5b46b5382979d14513678b9b4a408f4f040748e8c3fc9d-index.json /nix/store/s8xvcm8n4dk2qi6p4hrpcr07k0sx1wkr-en-croissant-pnpm-deps-0.8.0/v3/files/92/eb4f7911969bc579765b453f5cc68d038403368b663e12b5d4215956677c6142bc03d5bc787caa4e5b46b5382979d14513678b9b4a408f4f040748e8c3fc9d-index.json
19540c19540
<     "linux-x64-node-v18-{\"/@fortawesome/fontawesome-common-types/6.4.0\":{}}": {
---
>     "linux-arm64-node-v18-{\"/@fortawesome/fontawesome-common-types/6.4.0\":{}}": {
diff '--color=auto' -r /nix/store/ggnzrp25am692b887qcidb5bb7qbc6x2-en-croissant-pnpm-deps-0.8.0/v3/files/97/b89f7d0a53d8ead97c7dab5c8a7bfc592669e64cd2fc5bc4df4a7e20b0198b99ab3320fc976f5f6e91df56719ff3f1becae0dd8f4de974dc9e49ea0f2cafe3-index.json /nix/store/s8xvcm8n4dk2qi6p4hrpcr07k0sx1wkr-en-croissant-pnpm-deps-0.8.0/v3/files/97/b89f7d0a53d8ead97c7dab5c8a7bfc592669e64cd2fc5bc4df4a7e20b0198b99ab3320fc976f5f6e91df56719ff3f1becae0dd8f4de974dc9e49ea0f2cafe3-index.json
40c40
<     "linux-x64-node-v18-{\"/@esbuild/linux-arm64/0.19.8\":{},\"/@esbuild/linux-x64/0.19.8\":{}}": {
---
>     "linux-arm64-node-v18-{\"/@esbuild/linux-arm64/0.19.8\":{},\"/@esbuild/linux-x64/0.19.8\":{}}": {
52c52
<         "integrity": "sha512-j6UwdVufgcjslI7IRBq/yBXBqTlx4BPf6uhcceCAh2yq0W2nV04LwRyHMybczyLLuSm219JYPnzriJW7i5nvxg==",
---
>         "integrity": "sha512-beuCuXDhkQAo6N4WSp5BV2Aod7h19MQMeLZYjtbYL6rpWBhDosaO6kykoQZNZohM2DuavRvUBopRiH1KHnzZtg==",
54c54
<         "size": 9486336
---
>         "size": 8781824
diff '--color=auto' -r /nix/store/ggnzrp25am692b887qcidb5bb7qbc6x2-en-croissant-pnpm-deps-0.8.0/v3/files/ed/d2a04f2c498e5accc056586f56ae8f75ead03f1905efb9a1e2207cc951534e5da17672a5825ed0b024d328e3dd675bc18ce917e4f53cbc704d68b3234a5c93-index.json /nix/store/s8xvcm8n4dk2qi6p4hrpcr07k0sx1wkr-en-croissant-pnpm-deps-0.8.0/v3/files/ed/d2a04f2c498e5accc056586f56ae8f75ead03f1905efb9a1e2207cc951534e5da17672a5825ed0b024d328e3dd675bc18ce917e4f53cbc704d68b3234a5c93-index.json
90c90
<     "linux-x64-node-v18-{\"/@swc/core-linux-arm64-gnu/1.3.100\":{},\"/@swc/core-linux-arm64-musl/1.3.100\":{},\"/@swc/core-linux-x64-gnu/1.3.100\":{},\"/@swc/core-linux-x64-musl/1.3.100\":{},\"/@swc/counter/0.1.2\":{},\"/@swc/types/0.1.5\":{}}": {
---
>     "linux-arm64-node-v18-{\"/@swc/core-linux-arm64-gnu/1.3.100\":{},\"/@swc/core-linux-arm64-musl/1.3.100\":{},\"/@swc/core-linux-x64-gnu/1.3.100\":{},\"/@swc/core-linux-x64-musl/1.3.100\":{},\"/@swc/counter/0.1.2\":{},\"/@swc/types/0.1.5\":{}}": {
```
