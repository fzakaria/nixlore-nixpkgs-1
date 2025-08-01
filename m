From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kulala-ls: init at 1.9.0
Date: Fri, 01 Aug 2025 01:46:25 +0000
Message-ID: <385105.c3141883443@nixpkgs.nixlore.dev>
In-Reply-To: <385105@nixpkgs.nixlore.dev>
References: <385105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385105#issuecomment-3141883443
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 385105`

Logs: https://github.com/Iamanaws/nixpkgs-review-gha/actions/runs/16664066045

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kulala-ls

---
### `aarch64-linux`

  :x: 1 package failed to build:

- kulala-ls

---

Error logs: `aarch64-linux`

kulala-ls
<pre>    code: 'MODULE_NOT_FOUND',
    requireStack: [
      '/build/source/node_modules/rollup/dist/native.js',
      '/build/source/node_modules/rollup/dist/shared/parseAst.js',
      '/build/source/node_modules/rollup/dist/shared/rollup.js',
      '/build/source/node_modules/rollup/dist/bin/rollup'
    ]
  }
}

Node.js v22.17.0

ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build:server) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kulala-ls

---

Error logs: `x86_64-darwin`

kulala-ls
<pre>    code: 'MODULE_NOT_FOUND',
    requireStack: [
      '/nix/build/nix-build-kulala-ls-1.9.0.drv-3851-1961882171/source/node_modules/rollup/dist/native.js',
      '/nix/build/nix-build-kulala-ls-1.9.0.drv-3851-1961882171/source/node_modules/rollup/dist/shared/parseAst.js',
      '/nix/build/nix-build-kulala-ls-1.9.0.drv-3851-1961882171/source/node_modules/rollup/dist/shared/rollup.js',
      '/nix/build/nix-build-kulala-ls-1.9.0.drv-3851-1961882171/source/node_modules/rollup/dist/bin/rollup'
    ]
  }
}

Node.js v22.17.0

ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build:server) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kulala-ls

---

Error logs: `aarch64-darwin`

kulala-ls
<pre>    code: 'MODULE_NOT_FOUND',
    requireStack: [
      '/nix/build/nix-build-kulala-ls-1.9.0.drv-3553-2847606283/source/node_modules/rollup/dist/native.js',
      '/nix/build/nix-build-kulala-ls-1.9.0.drv-3553-2847606283/source/node_modules/rollup/dist/shared/parseAst.js',
      '/nix/build/nix-build-kulala-ls-1.9.0.drv-3553-2847606283/source/node_modules/rollup/dist/shared/rollup.js',
      '/nix/build/nix-build-kulala-ls-1.9.0.drv-3553-2847606283/source/node_modules/rollup/dist/bin/rollup'
    ]
  }
}

Node.js v22.17.0

ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build:server) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>
