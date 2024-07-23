From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] digikam: modernize, update, and use Qt 6; libsForQt5.libqtav: drop
Date: Tue, 23 Jul 2024 19:07:42 +0000
Message-ID: <329470.rc1688569318@nixpkgs.nixlore.dev>
In-Reply-To: <329470.rc1688547936@nixpkgs.nixlore.dev>
References: <329470@nixpkgs.nixlore.dev> <329470.rc1688547936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329470#discussion_r1688569318
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
> @@ -1,149 +1,213 @@
> [...]
> -    homepage = "https://www.digikam.org";
> -    maintainers = with maintainers; [ ];
> -    platforms = platforms.linux;
> +  meta = {
> +    description = "Photo management application";
> +    homepage = "https://www.digikam.org/";
> +    changelog = "${finalAttrs.src.meta.homepage}-/blob/master/project/NEWS.${finalAttrs.version}";
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

I'd prefer to get consensus before explicitly contradicting the manual.
And then the manual should be updated in that case.
