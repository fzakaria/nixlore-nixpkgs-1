From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos] Add services.atuin.package option
Date: Sun, 18 Feb 2024 11:57:51 +0000
Message-ID: <289741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289741
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `services.atuin` options do not yet feature a `services.atuin.package` to set the `atuin` package. This might be helpful for people that want to pin `atuin` to a specific version. This is helpful because `atuin` enforces (from 18.0.0 on, AFAIK) that the sync server version and the client version match (as in "are the same").

For people running nixos unstable on their end-user device but nixos stable on their server, this might be helpful.

---

I think this is a rather simple one, if someone wants to learn how to do that, I am here to help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289741
