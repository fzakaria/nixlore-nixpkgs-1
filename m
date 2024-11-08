From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Fri, 08 Nov 2024 07:40:50 +0000
Message-ID: <278529.rc1833844358@nixpkgs.nixlore.dev>
In-Reply-To: <278529.rc1832806347@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.rc1832806347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1833844358
X-GitHub-Login: FliegendeWurst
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

I don't. Usually someone with permission comes along relatively quickly. In fact 4 people with merge permission have already participated in this PR.
