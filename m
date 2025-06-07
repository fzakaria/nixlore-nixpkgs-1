From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: btop: Doesn't properly show fractional part of memory usage of processes
Date: Sat, 07 Jun 2025 19:27:26 +0000
Message-ID: <414830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414830
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

btop from nixpkgs always displays fractional part as 0, like 6.0M, 7.0M, not 6.5M, 7.7M
Tested on distrobox, btop in there shows it just fine (version 1.3.0)
Tested btop 1.3.2 from nixos 24.05, same issue, so I doubt this issue is on btop side

### Steps to reproduce

1. Open btop
2. Check memory usage of small program
3. Notice the fractional part is always 0

### Expected behaviour

It should display non-zero fractional part properly

### Screenshots

distrobox
![Image](https://github.com/user-attachments/assets/fa881958-e89a-42b9-b227-5eb8210e6ebe)
nix
![Image](https://github.com/user-attachments/assets/dd65d6a3-3ac6-47ac-b0cf-5f3e0d66bc01)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250605.d3d2d80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30pre20250521_76a4d4c2`
 - nixpkgs: `/nix/store/yq3hi63knlj4sgzl9hi6hnzrjmz9swkb-source`

### Notify maintainers

@khaneliman 
@rmcgibbo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414830
