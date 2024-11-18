From: "ajgon" <ajgon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python Package Shiboken6 Requires apple-sdk-15.0 on non-darwin setups
Date: Mon, 18 Nov 2024 18:59:33 +0000
Message-ID: <357046.c2483870744@nixpkgs.nixlore.dev>
In-Reply-To: <357046@nixpkgs.nixlore.dev>
References: <357046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357046#issuecomment-2483870744
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Having similar issue with `pyside6` package as well. I noticed it was updated 3 days ago, to make it optional, yet it still happens for me (after nix flake update) when trying to use `catppuccin-cursors` which depends on it (not sure if it's relevant though).~

Sorry, forget about it, works fine for me - I was tracking `nixos-unstable` instead of master :dizzy_face:
