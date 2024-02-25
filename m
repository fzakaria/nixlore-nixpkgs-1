From: "A1ca7raz" <A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homepage-dashboard: support local icons
Date: Sun, 25 Feb 2024 17:25:58 +0000
Message-ID: <291208.rc1501863293@nixpkgs.nixlore.dev>
In-Reply-To: <291208.rc1501785954@nixpkgs.nixlore.dev>
References: <291208@nixpkgs.nixlore.dev> <291208.rc1501785954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291208#discussion_r1501863293
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
> @@ -9,8 +9,23 @@
>  , fetchpatch
>  , makeBinaryWrapper
>  , nixosTests
> +, enableLocalIcons ? true

The iconpak includes both png and svg versions of icons, so the size may double.
