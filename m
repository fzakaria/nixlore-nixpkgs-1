From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slimserver: 8.4.0 -> 8.5.0
Date: Wed, 20 Mar 2024 13:00:57 +0000
Message-ID: <297452.rc1532040055@nixpkgs.nixlore.dev>
In-Reply-To: <297452.patch.b2f79605c3ca@nixpkgs.nixlore.dev>
References: <297452@nixpkgs.nixlore.dev> <297452.patch.b2f79605c3ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297452#discussion_r1532040055
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimserver/package.nix b/pkgs/by-name/sl/slimserver/package.nix
> @@ -6,7 +6,7 @@
>  , makeWrapper
>  , monkeysAudio
>  , nixosTests
> -, perl538Packages
> +, perlPackages

5.38 is the default now
