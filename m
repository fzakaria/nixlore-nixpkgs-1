From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Thu, 07 Nov 2024 20:06:24 +0000
Message-ID: <278529.rc1833302911@nixpkgs.nixlore.dev>
In-Reply-To: <278529.rc1832806347@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.rc1832806347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1833302911
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guymager/package.nix b/pkgs/by-name/gu/guymager/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  meta = {
> +    description = "Forensic imager for media acquisition";
> +    mainProgram = "guymager";
> +    homepage = "https://guymager.sourceforge.io";
> +    maintainers = with lib.maintainers; [ d3vil0p3r ];
> +    platforms = lib.platforms.unix;
> +    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];

Because the date of latest commit corresponds to the date of the latest stable release. So I guess they are the same.
