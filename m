From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Linux, x86_64] Deno crashes when using npm package (libstdc++.so.6: cannot open shared object file)
Date: Sat, 20 Jul 2024 14:39:04 +0000
Message-ID: <328668.c2241171313@nixpkgs.nixlore.dev>
In-Reply-To: <328668@nixpkgs.nixlore.dev>
References: <328668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328668#issuecomment-2241171313
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough, I got a different error:
```
error: Uncaught (in promise) Error: Cannot find module '/tmp/tmp.6CdaLl095N/home/.cache/deno/npm/registry.npmjs.org/duckdb/1.0.0/lib/binding/duckdb.node'
Require stack:
- /tmp/tmp.6CdaLl095N/home/.cache/deno/npm/registry.npmjs.org/duckdb/1.0.0/lib/duckdb-binding.js
- /tmp/tmp.6CdaLl095N/home/.cache/deno/npm/registry.npmjs.org/duckdb/1.0.0/lib/duckdb.js
- /tmp/tmp.6CdaLl095N/home/.cache/deno/npm/registry.npmjs.org/duckdb-async/1.0.0/dist/duckdb-async.js
- /tmp/tmp.6CdaLl095N/home/.cache/deno/npm/registry.npmjs.org/duckdb-async/1.0.0/dist/duckdb-async.js
    at Function.Module._resolveFilename (node:module:608:15)
    at Function.Module._load (node:module:486:27)
    at Module.require (node:module:674:19)
    at require (node:module:785:16)
    at Object.<anonymous> (file:///tmp/tmp.6CdaLl095N/home/.cache/deno/npm/registry.npmjs.org/duckdb/1.0.0/lib/duckdb-binding.js:4:15)
    at Object.<anonymous> (file:///tmp/tmp.6CdaLl095N/home/.cache/deno/npm/registry.npmjs.org/duckdb/1.0.0/lib/duckdb-binding.js:7:4)
    at Module._compile (node:module:730:34)
    at Object.Module._extensions..js (node:module:744:10)
    at Module.load (node:module:655:32)
    at Function.Module._load (node:module:523:12)
```
