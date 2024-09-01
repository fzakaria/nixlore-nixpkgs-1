From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: csharprepl: "No .NET SDKs were found."
Date: Sun, 01 Sep 2024 10:13:32 +0000
Message-ID: <338772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338772
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The program is unable to function due to .NET SDKs not found and exits with a core dump when trying to input.
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell --pure -p csharprepl`
2. Running `csharprepl` should exhibit the described issue

### Expected behavior
Program should not core dump.

### Screenshots
![image](https://github.com/user-attachments/assets/3ffde131-3048-4715-9efa-fa629f2c556d)


### Additional context
This doesn't seem to be a universal C# issue, eg. `csharper` package works fine.

### Notify maintainers

@DontEatOreo 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[jussi@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.11 (Vicuña), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-20.09.2387.0c81b9a4f17, nixos-unstable-21.03pre259798.84917aa00bf"`
 - nixpkgs: `/nix/store/nw283iw9sny24v5y3g29jbmnljf2n7vj-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338772
