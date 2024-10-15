From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 5.18.0 -> 5.21.0
Date: Tue, 15 Oct 2024 21:52:21 +0000
Message-ID: <348844.c2415230832@nixpkgs.nixlore.dev>
In-Reply-To: <348844@nixpkgs.nixlore.dev>
References: <348844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348844#issuecomment-2415230832
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I am getting `5.19.1` for `prisma --version` and wanted to make sure that it's not an issue.

```
.cache/nixpkgs-review/pr-348844 ❄️ >>> PRISMA_SCHEMA_ENGINE_BINARY="/nix/store/6clyqkisnl9a142d3blx6mxp1mhxwcnm-prisma-engines-5.21.0/bin/schema-engine" PRISMA_QUERY_ENGINE_BINARY="/nix/store/6clyqkisnl9a142d3blx6mxp1mhxwcnm-prisma-engines-5.21.0/bin/query-engine" PRISMA_QUERY_ENGINE_LIBRARY="/nix/store/6clyqkisnl9a142d3blx6mxp1mhxwcnm-prisma-engines-5.21.0/lib/libquery_engine.node" prisma --version
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to "openssl-1.1.x".
Please manually install OpenSSL and try installing Prisma again.
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to "openssl-1.1.x".
Please manually install OpenSSL and try installing Prisma again.
prisma                  : 5.19.1
@prisma/client          : Not found
Computed binaryTarget   : linux-nixos
Operating System        : linux
Architecture            : x64
Node.js                 : v20.17.0
Query Engine (Node-API) : libquery-engine 0000000000000000000000000000000000000000 (at ../../../../../nix/store/6clyqkisnl9a142d3blx6mxp1mhxwcnm-prisma-engines-5.21.0/lib/libquery_engine.node, resolved by PRISMA_QUERY_ENGINE_LIBRARY)
Schema Engine           : schema-engine-cli 0000000000000000000000000000000000000000 (at ../../../../../nix/store/6clyqkisnl9a142d3blx6mxp1mhxwcnm-prisma-engines-5.21.0/bin/schema-engine, resolved by PRISMA_SCHEMA_ENGINE_BINARY)
Schema Wasm             : @prisma/prisma-schema-wasm 5.19.1-2.69d742ee20b815d88e17e54db4a2a7a3b30324e3
Default Engines Hash    : 69d742ee20b815d88e17e54db4a2a7a3b30324e3
Studio                  : 0.502.0
```
