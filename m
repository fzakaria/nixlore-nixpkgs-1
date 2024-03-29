From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geary doesn`t get removed when included in excludePackages
Date: Fri, 29 Mar 2024 02:30:29 +0000
Message-ID: <299877.c2026499393@nixpkgs.nixlore.dev>
In-Reply-To: <299877@nixpkgs.nixlore.dev>
References: <299877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299877#issuecomment-2026499393
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Geary isn't installed this way:
https://github.com/NixOS/nixpkgs/blob/2726f127c15a4cc9810843b96cad73c7eb39e443/nixos/modules/services/x11/desktop-managers/cinnamon.nix#L231
Use `programs.geary.enable = false` instead
