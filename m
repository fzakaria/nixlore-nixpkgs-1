From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwlb: add option to set custom config.h
Date: Fri, 18 Oct 2024 07:21:45 +0000
Message-ID: <349363.rc1806003422@nixpkgs.nixlore.dev>
In-Reply-To: <349363.patch.e42bafccd5a3@nixpkgs.nixlore.dev>
References: <349363@nixpkgs.nixlore.dev> <349363.patch.e42bafccd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349363#discussion_r1806003422
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlb/package.nix b/pkgs/by-name/dw/dwlb/package.nix
> @@ -38,14 +39,37 @@ stdenv.mkDerivation {
> [...]
> +    "man"
> +  ];
> +
>    passthru.updateScript = unstableGitUpdater { };
>  
>    meta = {
> -    description = "Fast, feature-complete bar for dwl";
> +    description = "A fast, feature-complete bar for dwl";

Look at CONTRIBUTION.md. Some prefix is not neccessary.
