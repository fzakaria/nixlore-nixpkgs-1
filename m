From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mopidy-argos: init at version 1.15.0
Date: Fri, 29 Nov 2024 08:09:36 +0000
Message-ID: <273471.rc1863110507@nixpkgs.nixlore.dev>
In-Reply-To: <273471.patch.84500a07429c@nixpkgs.nixlore.dev>
References: <273471@nixpkgs.nixlore.dev> <273471.patch.84500a07429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273471#discussion_r1863110507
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

If this doesn't depend on mopidy directly, put in `pkgs/by-name`. See doc there for instructions.
