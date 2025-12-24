From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.6.1, nixos/turborepo-remote-cache: init
Date: Wed, 24 Dec 2025 11:38:15 +0000
Message-ID: <405218.c3689557465@nixpkgs.nixlore.dev>
In-Reply-To: <405218@nixpkgs.nixlore.dev>
References: <405218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405218#issuecomment-3689557465
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
vm-test-run-docker-tools-nix-shell> docker # [  348.955152] turborepo-remote-cache[7600]: {"severity":"ERROR","level":50,"time":1766576273033,"pid":7600,"hostname":"docker","err":{"type":"Error","message":"'allowedTokens' options must be a string[], undefined provided instead","stack":"Error: 'allowedTokens' options must be a string[], undefined provided instead\n    at <anonymous> (/nix/store/fz9ckidg30s6pyyfxdp55gl0gik1x3rq-turborepo-remote-cache-2.6.2/lib/node_modules/turborepo-remote-cache/src/plugins/remote-cache/auth/static.ts:8:11)\n    at Plugin.exec (/nix/store/fz9ckidg30s6pyyfxdp55gl0gik1x3rq-turborepo-remote-cache-2.6.2/lib/node_modules/turborepo-remote-cache/node_modules/.pnpm/avvio@9.1.0/node_modules/avvio/lib/plugin.js:125:28)\n    at Boot._loadPlugin (/nix/store/fz9ckidg30s6pyyfxdp55gl0gik1x3rq-turborepo-remote-cache-2.6.2/lib/node_modules/turborepo-remote-cache/node_modules/.pnpm/avvio@9.1.0/node_modules/avvio/boot.js:432:10)\n    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)"},"message":"'allowedTokens' options must be a string[], undefined provided instead"}
```
I see this show up a lot, is this a problem?
