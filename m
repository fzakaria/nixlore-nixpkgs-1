From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitmoji broken
Date: Sat, 11 Nov 2023 05:58:51 +0000
Message-ID: <266783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266783
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

gitmoji broken.

### Steps To Reproduce
Steps to reproduce the behavior:
```
❯ nix-env -iA nixos.gitmoji-cli
warning: name collision in input Nix expressions, skipping '/home/wzy/.local/state/nix/defexpr/channels_root/nixos'
suggestion: remove 'nixos' from either the root channels or the user channels
installing 'gitmoji-cli-8.5.0'
building '/nix/store/7g4ycm9c8bdq8345ww7a84by64mhrz3g-user-environment.drv'...
❯ gitmoji --help
(node:1067796) Warning: To load an ES module, set "type": "module" in the package.json or use the .mjs extension.
(Use `node --trace-warnings ...` to show where the warning was created)
/nix/store/dwj8812zz7a2kazadmcw138q5pdb1s9c-gitmoji-cli-8.5.0/lib/node_modules/gitmoji-cli/lib/cli.js:2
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
### Notify maintainers

~@dotlambda~ @NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266783
