From: "CaptainLexington" <CaptainLexington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre-Web CALIBRE_RECONNECT option
Date: Fri, 17 May 2024 00:35:16 +0000
Message-ID: <312323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312323
X-GitHub-Login: CaptainLexington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Calibre-Web exposes an API endpoint, `/reconnect`, to trigger refreshing data from the on-disk database to see if new entries are available. It is disabled by default, and must be enabled manually either by passing `-r` when instantiating the server or setting the `CALIBRE_RECONNECT` environment variable. As neither option is compatible with `services.calibre-web`, I would request a new property, `services.calibre-web.options.reconnectEndpoint`. 

### Notify maintainers

@pborzenkov 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.20240514.9ddcaff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312323
