From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: GDExtensions behave poorly
Date: Fri, 11 Jul 2025 10:58:47 +0000
Message-ID: <423915.c3061800266@nixpkgs.nixlore.dev>
In-Reply-To: <423915@nixpkgs.nixlore.dev>
References: <423915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423915#issuecomment-3061800266
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like something https://wiki.nixos.org/wiki/Nix-ld would help with in general.

For specific packages like `godotsteam`, we could probably package them in nixpkgs, but then that extension wouldn't work systems without nix.
