From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs-pro: init at 2.33.0
Date: Mon, 17 Mar 2025 12:32:55 +0000
Message-ID: <390482.rc1998633552@nixpkgs.nixlore.dev>
In-Reply-To: <390482.rc1997891507@nixpkgs.nixlore.dev>
References: <390482@nixpkgs.nixlore.dev> <390482.rc1997891507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390482#discussion_r1998633552
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamrs-pro/package.nix b/pkgs/by-name/ha/hamrs-pro/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://hamrs.app/";
> +    description = "Simple, portable logger tailored for activities like
> +Parks on the Air, Field Day, and more";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ ethancedwards8 ];

Will do. Thanks!
