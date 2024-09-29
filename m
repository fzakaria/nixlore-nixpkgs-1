From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/macos-builder.nix: Explain why and how to keep it stateless
Date: Sun, 29 Sep 2024 13:54:20 +0000
Message-ID: <325674.c2381366850@nixpkgs.nixlore.dev>
In-Reply-To: <325674@nixpkgs.nixlore.dev>
References: <325674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325674#issuecomment-2381366850
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know I approved https://github.com/NixOS/nixpkgs/pull/207958 but I'm personally a bit inclined to roll it back based on the points @nbraud brought up.  It seems like the upside (not warning about an unset `stateVersion`) doesn't justify the downside (being bitten when you want to add any NixOS modules to the `macos-builder.nix` profile that use `stateVersion`).  I know I've seen someone else bitten by this before.
