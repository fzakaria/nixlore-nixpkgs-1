From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: leo-editor does not run
Date: Thu, 15 Aug 2024 18:14:41 +0000
Message-ID: <334923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334923
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A config file is read-only, which causes the program to fail entirely.

### Steps To Reproduce
```console
~ > nix-shell -p leo-editor --run leo
fetching path input 'path:/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source'
setting leoID from os.getenv('USER'): 'axolotl'
read only: /nix/store/h6nlr03gfwicim9h8ychq67212lh44n1-leo-editor-6.7.8/share/leo-editor/leo/config/leoSettings.leo
/tmp/nix-shell-25713-0/rc: line 3: 28562 Segmentation fault      (core dumped) leo
```

### Expected behavior
The leo text editor should run when invoked.

### Notify maintainers

@leonardoce @kashw2

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
fetching path input 'path:/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334923
