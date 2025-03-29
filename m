From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librechat: init at 0.7.7
Date: Sat, 29 Mar 2025 09:04:18 +0000
Message-ID: <393133.c2763243737@nixpkgs.nixlore.dev>
In-Reply-To: <393133@nixpkgs.nixlore.dev>
References: <393133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393133#issuecomment-2763243737
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `nix shell nixpkgs#nixpkgs-review -c nixpkgs-review pr 'https://github.com/NixOS/nixpkgs/pull/393133'` and running it I get an error:
```bash
[nix-shell:~/.cache/nixpkgs-review/pr-393133]$ librechat-server --help
node:buffer:325
  throw new ERR_INVALID_ARG_TYPE(
  ^

TypeError [ERR_INVALID_ARG_TYPE]: The first argument must be of type string or an instance of Buffer, ArrayBuffer, or Array or an Array-like Object. Received undefined
    at Function.from (node:buffer:325:9)
    at Object.<anonymous> (/nix/store/kg80fjmwpjyasjzfi3mflp5hhpj040w5-librechat-0.7.7/lib/node_modules/LibreChat/api/server/utils/crypto.js:4:20)
    at Module._compile (node:internal/modules/cjs/loader:1554:14)
    at Object..js (node:internal/modules/cjs/loader:1706:10)
    at Module.load (node:internal/modules/cjs/loader:1289:32)
    at Function._load (node:internal/modules/cjs/loader:1108:12)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:220:24)
    at Module.require (node:internal/modules/cjs/loader:1311:12)
    at require (node:internal/modules/helpers:136:16) {
  code: 'ERR_INVALID_ARG_TYPE'
}

Node.js v22.14.0
```
