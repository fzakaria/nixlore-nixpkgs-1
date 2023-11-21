From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitmoji broken
Date: Tue, 21 Nov 2023 16:41:36 +0000
Message-ID: <266783.c1821280066@nixpkgs.nixlore.dev>
In-Reply-To: <266783@nixpkgs.nixlore.dev>
References: <266783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266783#issuecomment-1821280066
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still cannot:

```sh
❯ nix-env -iA nixos.gitmoji-cli
warning: name collision in input Nix expressions, skipping '/home/wzy/.local/state/nix/defexpr/channels_root/nixos'
suggestion: remove 'nixos' from either the root channels or the user channels
installing 'gitmoji-cli-9.0.0'
building '/nix/store/wkiyflb9adbv0f1fyr16p0d51xgvfim5-user-environment.drv'...
❯ gitmoji --version
(node:36784) Warning: To load an ES module, set "type": "module" in the package.json or use the .mjs extension.
(Use `node --trace-warnings ...` to show where the warning was created)
/nix/store/g06q0h9a9hb5zgm1vnpddi062hpy3hpa-gitmoji-cli-9.0.0/lib/node_modules/gitmoji-cli/lib/cli.js:2
import meow from 'meow';
^^^^^^

SyntaxError: Cannot use import statement outside a module
    at internalCompileFunction (node:internal/vm:73:18)
    at wrapSafe (node:internal/modules/cjs/loader:1178:20)
    at Module._compile (node:internal/modules/cjs/loader:1220:27)
    at Module._extensions..js (node:internal/modules/cjs/loader:1310:10)
    at Module.load (node:internal/modules/cjs/loader:1119:32)
    at Module._load (node:internal/modules/cjs/loader:960:12)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:86:12)
    at node:internal/main/run_main_module:23:47

Node.js v18.18.2
```
