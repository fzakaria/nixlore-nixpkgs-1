From: "aequitas" <aequitas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/frigate: api urls broken
Date: Wed, 19 Mar 2025 21:16:53 +0000
Message-ID: <391383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391383
X-GitHub-Login: aequitas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Commit https://github.com/NixOS/nixpkgs/commit/5c3df8025f0126508e93387b46c9d4cdec1c4512#diff-16fc7b51fe55ea2b51ee55219c9c8114cd772ad2ab34c74d7af8c186d4425750 seems to have broken the `/api/stats` and `/api/version` endpoints.

### Steps to reproduce

Visit "System metrics" under the gear icon in the Frigate interface. All pages remain empty.

Visit `<frigate_url>/api/version`, returns `{"detail":"Not Found"}`

### Expected behaviour

Working stats and version

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 24.11 (Vicuna), 24.11.715814.da044451c6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@mweinelt

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391383
