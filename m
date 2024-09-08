From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.ttyd uses overzealous (incorrect) assertion for SSL
Date: Sun, 08 Sep 2024 02:41:39 +0000
Message-ID: <340414.c2336521834@nixpkgs.nixlore.dev>
In-Reply-To: <340414@nixpkgs.nixlore.dev>
References: <340414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340414#issuecomment-2336521834
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've committed a fixed ttyd.nix file to my own flake that fixes the assertion (as well as adding the "--ssl" flag, which was missing)
https://github.com/dmayle/nix-config/blob/main/nixos-profiles/ttyd.nix
