From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] misskey: clean up & 2024.11.0 -> 2025.6.3
Date: Wed, 09 Jul 2025 13:58:53 +0000
Message-ID: <423156.c3052789563@nixpkgs.nixlore.dev>
In-Reply-To: <423156@nixpkgs.nixlore.dev>
References: <423156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423156#issuecomment-3052789563
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423156`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/16167953989

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- misskey

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- misskey

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- misskey

---

Error logs: `x86_64-darwin`

misskey
<pre>    ...<5 lines>...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/subprocess.py", line 1972, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'xcodebuild'
gyp ERR! configure error
gyp ERR! stack Error: `gyp` failed with exit code: 1
gyp ERR! stack at ChildProcess.<anonymous> (/private/tmp/nix-build-misskey-2025.6.3.drv-0/source/node_modules/.pnpm/node-gyp@11.2.0/node_modules/node-gyp/lib/configure.js:317:18)
gyp ERR! stack at ChildProcess.emit (node:events:518:28)
gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:293:12)
gyp ERR! System Darwin 22.6.0
gyp ERR! command "/nix/store/swzij8xmzv1c81rvhcf2fzlnarjpjcnb-nodejs-22.16.0/bin/node" "/private/tmp/nix-build-misskey-2025.6.3.drv-0/source/node_modules/.pnpm/node-gyp@11.2.0/node_modules/node-gyp/bin/node-gyp.js" "-j" "max" "rebuild"
gyp ERR! cwd /private/tmp/nix-build-misskey-2025.6.3.drv-0/source/node_modules/.pnpm/re2@1.22.1/node_modules/re2
gyp ERR! node -v v22.16.0
gyp ERR! node-gyp -v v11.2.0
gyp ERR! not ok
 ELIFECYCLE  Command failed with exit code 1.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- misskey
