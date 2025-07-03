From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ungoogled-chromium: Freezes on startup
Date: Thu, 03 Jul 2025 08:25:43 +0000
Message-ID: <422005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422005
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The browser launches, everything is fine for a few seconds on the start page but it quickly hangs for a minute and then exists.

### Steps to reproduce

Add `ungoogled-chromium` to your package set in configuration.nix and run `chromium-browser` in bash.

### Expected behaviour

The browser continues to be interactive to be able to browse the web.

### Screenshots

_No response_

### Relevant log output

```console
[13479:13494:0703/041827.623638:ERROR:net/cert/ev_root_ca_metadata.cc:162] Failed to decode OID: 0
[13517:13530:0703/041827.735018:ERROR:net/socket/ssl_client_socket_impl.cc:897] handshake failed; returned -1, SSL error code 1, net_error -202
Segmentation fault (core dumped)
```

### Additional context

That output is from the terminal (xterm). I'm on NixOS 25.05, I use X11 and XMonad with the modesetting driver, but I don't think it's my graphics stack that's causing issues.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.805252.b43c397f6c21`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(zero): `""`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/q0b32kq4djk8iz4bs93hkz3ldrnbvfbb-nixos-25.05/nixos`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/422005
