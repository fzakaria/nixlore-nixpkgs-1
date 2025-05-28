From: "dseum" <dseum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify: hash mismatch in fixed-output derivation for spotify-1.2.64.408 aarch64
Date: Wed, 28 May 2025 14:12:24 +0000
Message-ID: <411745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411745
X-GitHub-Login: dseum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

darwin-rebuild with pkgs.spotify on nixpkgs-unstable fails with a hash mismatch (in my case, aarch64, but not sure about x86_64).

### Steps to reproduce

Have pkgs.spotify in systemPackages using nix-darwin.

### Expected behaviour

The hashes should match.

### Screenshots

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/kdkwh2qxrijm0gvx18awp32hgj7wnvrx-SpotifyARM64.dmg.drv':
         specified: sha256-28T+AxhnM1K6W50JUu9RdFRKsBRDTQulKK2+kk2RTMQ=
            got:    sha256-a3LPFX3/f58fuaEJmzcpsgI27yTaRltwftwOuJBN+nQ=
error: 1 dependencies of derivation '/nix/store/dp45vk915xihxfa1a1ylcmp5kn4bnrv1-spotify-1.2.64.408.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ka0z45hybvph5rxvkrg82ncf82qhgy4v-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jyls2icg64x6l0m7g0pajavpc3c4zzqf-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x03fj2q402jsqs3j0ai5xnqaxqwvlsly-darwin-system-25.11.44a7d0e.drv' failed to build
```

### Additional context

The last commit is from @Enzime , so wondering if you have any ideas?

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/8xkqqmadiclj5fm60zhssww72xn9j50b-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@matteo-pacini 
@Enzime 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411745
