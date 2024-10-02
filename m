From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: libcava 0.10.2 -> 0.10.3
Date: Wed, 02 Oct 2024 07:36:28 +0000
Message-ID: <345774.rc1783960513@nixpkgs.nixlore.dev>
In-Reply-To: <345774.patch.f00a2b79fb46@nixpkgs.nixlore.dev>
References: <345774@nixpkgs.nixlore.dev> <345774.patch.f00a2b79fb46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345774#discussion_r1783960513
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -45,7 +45,6 @@
>    wayland-scanner,
>    wireplumber,
>    wrapGAppsHook3,
> -
>    cavaSupport ? true,

I would keep this space as it improves separation between dependencies and "options".
