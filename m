From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cursor 0.50 crashes on aarch64-linux
Date: Thu, 05 Jun 2025 04:45:19 +0000
Message-ID: <414139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414139
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Cursor crashes 10 seconds after opening it, with error:
The window terminated unexpectedly (reason 'crashed', code: '133').

I can work around this by launching it like this:
> cursor  --js-flags="--nodecommit_pooled_pages"


From:
https://github.com/microsoft/vscode/issues/242742#issuecomment-2732924475

### Steps to reproduce

run cursor with 
> cursor

### Expected behaviour

it runs and does not crash

### Screenshots

_No response_

### Relevant log output

```console
....
)
    at Aa.value (file:///nix/store/6c8jqkqn11g4677n9vxxxzd6b3xqk4mj-cursor-0.50.5-extracted/usr/share/cursor/resources/app/out/main.js:30:6628)
    at $.B (file:///nix/store/6c8jqkqn11g4677n9vxxxzd6b3xqk4mj-cursor-0.50.5-extracted/usr/share/cursor/resources/app/out/main.js:32:2373)
    at $.fire (file:///nix/store/6c8jqkqn11g4677n9vxxxzd6b3xqk4mj-cursor-0.50.5-extracted/usr/share/cursor/resources/app/out/main.js:32:2591)
    at qh.addRecentlyOpened (file:///nix/store/6c8jqkqn11g4677n9vxxxzd6b3xqk4mj-cursor-0.50.5-extracted/usr/share/cursor/resources/app/out/main.js:53:35716)
[main 2025-06-05T04:31:27.181Z] [UtilityProcess id: 2, type: fileWatcher, pid: 79197]: crashed with code 15 and reason 'killed'
[main 2025-06-05T04:31:41.618Z] Extension host with pid 79651 exited with code: 0, signal: unknown.
[main 2025-06-05T04:31:41.620Z] [UtilityProcess id: 3, type: fileWatcher, pid: 79636]: crashed with code 15 and reason 'killed'
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.4-asahi, NixOS, 24.11 (Vicuna), 24.11.20250429.b000159`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/9s6w9w0qkgrn6g9hxj6q3isbwbhnibxm-source`


Cursor metadata

Version: 0.50.5
VSCode Version: 1.96.2
Commit: 96e5b01ca25f8fbd4c4c10bc69b15f6228c80770
Date: 2025-05-18T04:19:41.984Z
Electron: 34.3.4
Chromium: 132.0.6834.210
Node.js: 20.18.3
V8: 13.2.152.41-electron.0
OS: Linux arm64 6.12.4-asahi

### Notify maintainers

@aspauldingcode 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414139
