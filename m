From: "ptrca" <ptrca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binwalk: this derivation has bad 'meta.outputsToInstall'
Date: Thu, 22 May 2025 15:29:05 +0000
Message-ID: <409801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409801
X-GitHub-Login: ptrca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

```bash
➤ nix-channel --list                                                                      
nixpkgs https://nixos.org/channels/nixpkgs-unstable
➤ nix-env -iA nixpkgs.binwalk                                                             
installing 'binwalk-3.1.0'                                                                
error: this derivation has bad 'meta.outputsToInstall'
```

### Steps to reproduce

`nix-env -iA nixpkgs.binwalk`

### Expected behaviour

binwalk shall be installed successfully.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm using nix as a package manager without nixos.

### System metadata

- system: `"x86_64-linux"`                                                                
- host os: `Linux 6.14.6-arch1-1, Arch Linux, noversion, rolling`                         
- multi-user?: `no`                                                                       
- sandbox: `no`                                                                           
- version: `nix-env (Nix) 2.29pre20250409_e76bbe41`                                      
- nixpkgs: `/nix/store/j6jq78rxanhzr0wffx23lglzz071bdh3-nixpkgs/nixpkgs`

### Notify maintainers

@koral @felbinger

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409801
