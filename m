From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caddy: setting configFile doesn't work
Date: Wed, 06 Dec 2023 19:17:35 +0000
Message-ID: <272532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272532
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I wanted to configure caddy with my own config file, setting `services.caddy.configFile = pkgs.writeTextDir "Caddyfile" ''…'';` as documented in the option.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use above snippet
2. Observe how caddy does not start, as `/etc/caddy/Caddyfile` does not exist.
3. look at the filesystem, observe there's a `/etc/caddy/caddy_config` directory with a `Caddyfile` inside, while `ExecStart` sets `--config /etc/caddy/Caddyfile`

Possibly introduced in c01874615be331a9f2832488ac56515bf1804197

### Notify maintainers

@Sohalt @Br1ght0ne @emilylange @techknowlogick 


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272532
