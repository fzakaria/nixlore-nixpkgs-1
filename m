From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.40.128 -> 4.41.97
Date: Mon, 18 Nov 2024 11:47:12 +0000
Message-ID: <351762.c2482812568@nixpkgs.nixlore.dev>
In-Reply-To: <351762@nixpkgs.nixlore.dev>
References: <351762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351762#issuecomment-2482812568
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release segfaults at start on my machine.

Previous release (4.40.128) works just fine:
```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:NixOS/nixpkgs/23013c12a779831597abfc9aa5e59ed8cbc86e29#slack
```
Update release just segfaults at start:
```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:NixOS/nixpkgs/011ff65c38d9419be13d77406f752fdd33b3c29e#slack
```
