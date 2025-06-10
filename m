From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.102 -> 1.11.103
Date: Tue, 10 Jun 2025 19:18:06 +0000
Message-ID: <415625.c2960346616@nixpkgs.nixlore.dev>
In-Reply-To: <415625@nixpkgs.nixlore.dev>
References: <415625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415625#issuecomment-2960346616
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415625`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/15567668842

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- element-desktop
- element-web (element-web-unwrapped)

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- element-desktop
- element-web (element-web-unwrapped)

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- element-desktop

  :white_check_mark: 1 package built:

- element-web (element-web-unwrapped)

---

Error logs: `x86_64-darwin`

element-desktop
<pre>                    ^

Error: listen EPERM: operation not permitted /nix/var/nix-build-element-desktop-1.11.103.drv-0/tsx-351/28030.pipe
    at Server.setupListenHandle [as _listen2] (node:net:1915:21)
    at listenInCluster (node:net:1994:12)
    at Server.listen (node:net:2116:5)
    at file:///nix/var/nix-build-element-desktop-1.11.103.drv-0/source/node_modules/tsx/dist/cli.mjs:53:32420
    at new Promise (<anonymous>)
    at createIpcServer (file:///nix/var/nix-build-element-desktop-1.11.103.drv-0/source/node_modules/tsx/dist/cli.mjs:53:32398)
    at async file:///nix/var/nix-build-element-desktop-1.11.103.drv-0/source/node_modules/tsx/dist/cli.mjs:55:459 {
  code: 'EPERM',
  errno: -1,
  syscall: 'listen',
  address: '/nix/var/nix-build-element-desktop-1.11.103.drv-0/tsx-351/28030.pipe',
  port: -1
}

Node.js v22.14.0
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- element-desktop

  :white_check_mark: 1 package built:

- element-web (element-web-unwrapped)

---

Error logs: `aarch64-darwin`

element-desktop
<pre>                    ^

Error: listen EPERM: operation not permitted /nix/var/nix-build-element-desktop-1.11.103.drv-0/tsx-351/15070.pipe
    at Server.setupListenHandle [as _listen2] (node:net:1915:21)
    at listenInCluster (node:net:1994:12)
    at Server.listen (node:net:2116:5)
    at file:///nix/var/nix-build-element-desktop-1.11.103.drv-0/source/node_modules/tsx/dist/cli.mjs:53:32420
    at new Promise (<anonymous>)
    at createIpcServer (file:///nix/var/nix-build-element-desktop-1.11.103.drv-0/source/node_modules/tsx/dist/cli.mjs:53:32398)
    at async file:///nix/var/nix-build-element-desktop-1.11.103.drv-0/source/node_modules/tsx/dist/cli.mjs:55:459 {
  code: 'EPERM',
  errno: -1,
  syscall: 'listen',
  address: '/nix/var/nix-build-element-desktop-1.11.103.drv-0/tsx-351/15070.pipe',
  port: -1
}

Node.js v22.14.0
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
