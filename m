From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feat: Caddy support for Fluidd & moonraker
Date: Sun, 01 Sep 2024 23:53:29 +0000
Message-ID: <338904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338904
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As it currently stands, the `fluidd` and `moonraker` modules all but force you to use nginx. It's possible to disable it with `lib.mkForce`, and then slowly churn through a Caddy config yourself -- but it would be nice if these modules supported Caddy` as much as they support nginx.

This is useful for a number of reasons, including features you can get in Caddy in particular, but not nginx, and the fact that Caddy is written in a memory safe language (which may have beneficial security implications).

Relevant maintainers: @zhaofengli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338904
