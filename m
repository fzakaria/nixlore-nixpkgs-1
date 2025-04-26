From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: add phanirithvij to maintainers
Date: Sat, 26 Apr 2025 13:29:43 +0000
Message-ID: <402023.rc2061312373@nixpkgs.nixlore.dev>
In-Reply-To: <402023@nixpkgs.nixlore.dev>
References: <402023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402023#discussion_r2061312373
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -14,7 +15,7 @@ let
>        initConfig,
>        updateUrl,
>        license ? lib.licenses.mit,
> -      maintainers ? [ lib.maintainers.phanirithvij ],
> +      maintainers ? dprint.meta.maintainers,

Personally, I’m not using dprint plugins from nixpkgs at the moment. Would it be possible to make the default empty? :bow:
