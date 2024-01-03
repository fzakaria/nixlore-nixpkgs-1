From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Wed, 03 Jan 2024 23:02:11 +0000
Message-ID: <277221.rc1441068887@nixpkgs.nixlore.dev>
In-Reply-To: <277221.patch.a880b5065d1e@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev> <277221.patch.a880b5065d1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#discussion_r1441068887
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12101,11 +12101,11 @@ with pkgs;
>  
>    pinentry = libsForQt5.callPackage ../tools/security/pinentry { };

This will still bring in all the flavours (through `gnupg`) so the overrides below are pointless.
