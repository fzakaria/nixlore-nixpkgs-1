From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Fri, 03 Nov 2023 03:19:51 +0000
Message-ID: <264965.rc1381125382@nixpkgs.nixlore.dev>
In-Reply-To: <264965.rc1381124458@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.rc1381124458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1381125382
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -12,6 +12,7 @@
>  , widevine-cdm
>  , enableVulkan ? stdenv.isLinux
>  , vulkan-loader
> +, isQt6 ? false

c3458dd757c1
