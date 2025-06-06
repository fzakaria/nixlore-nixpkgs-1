From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlitestudio: include official plugins
Date: Fri, 06 Jun 2025 06:53:58 +0000
Message-ID: <413765.rc2131620151@nixpkgs.nixlore.dev>
In-Reply-To: <413765.patch.939e7073d3de@nixpkgs.nixlore.dev>
References: <413765@nixpkgs.nixlore.dev> <413765.patch.939e7073d3de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413765#discussion_r2131620151
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlitestudio/package.nix b/pkgs/by-name/sq/sqlitestudio/package.nix
> @@ -8,6 +8,8 @@
>    python3,
>    copyDesktopItems,
>    makeDesktopItem,
> +
> +  sqlitestudio-plugins,

Might add an option as well
