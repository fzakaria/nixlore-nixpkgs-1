From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong type types.path for nullable config field.
Date: Fri, 29 Nov 2024 19:29:01 +0000
Message-ID: <360203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360203
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/4633a7c72337ea8fd23a4f2ba3972865e3ec685d/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix#L25

The module config should allow null path if you don't want to specify the config, so the type should probably be something like
`types.path or types.null`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360203
