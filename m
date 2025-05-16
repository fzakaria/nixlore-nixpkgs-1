From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rquickshare: fix darwin build
Date: Fri, 16 May 2025 07:22:18 +0000
Message-ID: <407529.rc2092485396@nixpkgs.nixlore.dev>
In-Reply-To: <407529.patch.3aedf37e03aa@nixpkgs.nixlore.dev>
References: <407529@nixpkgs.nixlore.dev> <407529.patch.3aedf37e03aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407529#discussion_r2092485396
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -21,6 +21,7 @@
>    webkitgtk_4_1,
>    wrapGAppsHook4,
>    writeShellScript,
> +  darwin,

unused
