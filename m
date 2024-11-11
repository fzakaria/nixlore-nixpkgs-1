From: "luveti" <luveti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pg_config: The real pg_config can be found in the -dev output.
Date: Mon, 11 Nov 2024 20:02:30 +0000
Message-ID: <355261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355261
X-GitHub-Login: luveti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pg_config` does not work. I ran into this issue while running `timescaledb-tune`, but running `pg_config` directly does not work either. 

### Steps To Reproduce
Steps to reproduce the behavior:
`nix shell github:NixOS/nixpkgs/e1b70fb06158edd5dde073031fb367b6e709cf3f#postgresql_17 --command pg_config`

The same error occurs with all previously available PostgreSQL versions as well.

### Notify maintainers

@wolfgangwalther

### Metadata



---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355261
