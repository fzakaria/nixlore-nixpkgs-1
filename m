From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixos/plausible
Date: Mon, 06 May 2024 09:56:40 +0000
Message-ID: <309520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309520
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build nixos plausible systemd start script

### Build log
```
/nix/store/qkhq8k9pj4jvv55p0iw98vzhlz4g1dw6-unit-script-plausible-start/bin/plausible-start: line 18: syntax error near unexpected token `Plausible.Release.prepare'
/nix/store/qkhq8k9pj4jvv55p0iw98vzhlz4g1dw6-unit-script-plausible-start/bin/plausible-start: line 18: `/nix/store/jsimsa3yk3pvl228mzxicbs4z4l784iq-plausible-2.0.0/bin/plausible eval "(Plausible.Release.prepare() ; Plausible.Auth.create_user(\"$ADMIN_USER_NAME\", \"$ADMIN_USER_EMAIL\", \"$ADMIN_USER_PWD\"))"'
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309520
