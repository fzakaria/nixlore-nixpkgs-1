From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plex-desktop: cannot open sign in link
Date: Wed, 12 Mar 2025 18:02:46 +0000
Message-ID: <389300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389300
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Running plex-desktop, I get the following errors when trying to hit `Sign in`:





### Steps to reproduce

```bash
NIXPKGS_ALLOW_UNFREE=1 nix-shell -p plex-desktop --run plex-desktop
```

### Expected behaviour

The link opens or something

### Screenshots

_No response_

### Relevant log output

```console
Cannot load libcuda.so.1
[221349:221349:0312/184921.575762:ERROR:context_group.cc(146)] ContextResult::kFatalFailure: WebGL1 blocklisted
[221349:221349:0312/184921.577270:ERROR:context_group.cc(146)] ContextResult::kFatalFailure: WebGL1 blocklisted
[221349:221349:0312/184922.180697:ERROR:context_group.cc(146)] ContextResult::kFatalFailure: WebGL1 blocklisted
XPCOMGlueLoad error for file /nix/store/ncr0pffrb2flf7c9wwh6h58q3sawcj6i-firefox-136.0/lib/firefox/libmozgtk.so:
/nix/store/fqjmm31anyclsikj1wsp3rwb14a20idh-wayland-1.23.1/lib/libwayland-cursor.so.0: undefined symbol: wl_proxy_marshal_flags
Couldn't load XPCOM.
```

### Additional context

_No response_

### System metadata

Display: Wayland/sway
OS: NixOS

### Notify maintainers

@detroyejr 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/389300
