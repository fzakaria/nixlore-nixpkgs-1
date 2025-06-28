From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtool: init at 1.13.0
Date: Sat, 28 Jun 2025 07:18:33 +0000
Message-ID: <420696.rc2173154572@nixpkgs.nixlore.dev>
In-Reply-To: <420696.patch.77059a74be10@nixpkgs.nixlore.dev>
References: <420696@nixpkgs.nixlore.dev> <420696.patch.77059a74be10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420696#discussion_r2173154572
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtool/package.nix b/pkgs/by-name/xt/xtool/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = {
> +    description = "Cross-platform Xcode replacement";
> +    homepage = "https://xtool.sh";
> +    changelog = "https://github.com/xtool-org/xtool/releases";
> +    license = lib.licenses.mit;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ ];

Do not submit orphaned packages, assign a maintainer (***most*** preferably yourself).
