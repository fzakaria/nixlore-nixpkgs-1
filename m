From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: update to v2.14.1
Date: Fri, 25 Apr 2025 20:34:51 +0000
Message-ID: <397714.c2831382098@nixpkgs.nixlore.dev>
In-Reply-To: <397714@nixpkgs.nixlore.dev>
References: <397714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397714#issuecomment-2831382098
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with NixOS Discourse (`firefoxpwa site install https://discourse.nixos.org/manifest.webmanifest`), works very nicely!
```
[nix-shell:~/.cache/nixpkgs-review/pr-397714-3]$ firefoxpwa profile list
========================= Default ==========================
Description: Default profile for all web apps
ID: 00000000000000000000000000

Apps:
- NixOS Discourse: https://discourse.nixos.org/manifest.webmanifest (01JSQAEVRY1GCP600Q3S18Y69F)
```
