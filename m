From: "matj1" <matj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: decent-sampler is missing the VST plugins
Date: Sun, 25 Feb 2024 00:17:57 +0000
Message-ID: <291270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291270
X-GitHub-Login: matj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Decent Sampler is supposed to have a standalone app, a VST2 plugin and a VST3 plugin. The package decent-sampler installs only the standalone app.

The downloaded archive contains also `DecentSampler.so` which is the VST2 plugin and the directory `DecentSampler.vst3` which is the VST3 plugin.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install decent-sampler.
2. Look for the VST plugins
3. Don't find them.

### Expected behavior
The VST3 plugin should be installed in `lib/vst3` of the package and the VST2 plugin too should be in the package, but I don't know where exactly.

### Notify maintainers
@adam248

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

- system: `"x86_64-linux"`
- host os: `Linux 6.1.78, NixOS, 24.05 (Uakari), 24.05pre587158.cbc4211f0aff`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.1`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291270
