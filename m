From: "kahlstrm" <kahlstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rquickshare: fix darwin build
Date: Fri, 16 May 2025 08:21:25 +0000
Message-ID: <407529.rc2092576398@nixpkgs.nixlore.dev>
In-Reply-To: <407529.rc2092485396@nixpkgs.nixlore.dev>
References: <407529@nixpkgs.nixlore.dev> <407529.rc2092485396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407529#discussion_r2092576398
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
> @@ -21,6 +21,7 @@
>    webkitgtk_4_1,
>    wrapGAppsHook4,
>    writeShellScript,
> +  darwin,

Good catch, did some other debugging first with tauri build until I ended up with the patch-solution.
