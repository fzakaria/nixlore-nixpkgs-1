From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove with lib Part 2
Date: Tue, 03 Jun 2025 13:57:33 +0000
Message-ID: <413589.rc2123913195@nixpkgs.nixlore.dev>
In-Reply-To: <413589.rc2123875552@nixpkgs.nixlore.dev>
References: <413589@nixpkgs.nixlore.dev> <413589.rc2123875552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413589#discussion_r2123913195
X-GitHub-Login: liberodark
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

Hi,

Just for question you are sure is not fine ?
`maintainers = [ lib.maintainers.pinpox ];`
Because in my mind is ok to do.

Best Regards
