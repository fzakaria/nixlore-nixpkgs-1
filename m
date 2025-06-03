From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove with lib Part 2
Date: Tue, 03 Jun 2025 13:47:33 +0000
Message-ID: <413589.rc2123882536@nixpkgs.nixlore.dev>
In-Reply-To: <413589.rc2123875552@nixpkgs.nixlore.dev>
References: <413589@nixpkgs.nixlore.dev> <413589.rc2123875552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413589#discussion_r2123882536
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fiche/package.nix b/pkgs/by-name/fi/fiche/package.nix
> @@ -34,9 +34,9 @@ stdenv.mkDerivation rec {
>  
>      homepage = "https://github.com/solusipse/fiche";
>      changelog = "https://github.com/solusipse/fiche/releases/tag/${version}";
> -    license = licenses.mit;
> -    maintainers = [ maintainers.pinpox ];
> -    platforms = platforms.all;
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.pinpox ];

How come? Do we have the same issue in the previous PR that has already been merged?

Nice catch btw!
