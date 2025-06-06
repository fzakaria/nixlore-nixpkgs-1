From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlitestudio: include official plugins
Date: Fri, 06 Jun 2025 07:03:44 +0000
Message-ID: <413765.rc2131634088@nixpkgs.nixlore.dev>
In-Reply-To: <413765.rc2131620151@nixpkgs.nixlore.dev>
References: <413765@nixpkgs.nixlore.dev> <413765.rc2131620151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413765#discussion_r2131634088
X-GitHub-Login: pelikanade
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

Yes, I can definitely add an option here and make it default to true. (The upstream package includes these plugins by default)
