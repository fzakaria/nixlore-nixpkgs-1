From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mopidy-argos: init at version 1.15.0
Date: Tue, 10 Dec 2024 13:12:26 +0000
Message-ID: <273471.rc1878070145@nixpkgs.nixlore.dev>
In-Reply-To: <273471.rc1863110507@nixpkgs.nixlore.dev>
References: <273471@nixpkgs.nixlore.dev> <273471.rc1863110507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273471#discussion_r1878070145
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
> @@ -7,6 +7,8 @@ lib.makeScope newScope (self: with self; {
>  
>    mopidy = callPackage ./mopidy.nix { };
>  
> +  mopidy-argos = callPackage ./argos.nix { };

The reason I say this is that scopes are more complex to deal with especially when it comes to overriding. Top-level by-name packages are preferred.
