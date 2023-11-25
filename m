From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammactl: don't need wlroots
Date: Sat, 25 Nov 2023 19:38:25 +0000
Message-ID: <269975.rc1405211393@nixpkgs.nixlore.dev>
In-Reply-To: <269975.patch.fad0f4873032@nixpkgs.nixlore.dev>
References: <269975@nixpkgs.nixlore.dev> <269975.patch.fad0f4873032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269975#discussion_r1405211393
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-gammactl/dont-need-wlroots.diff b/pkgs/tools/wayland/wl-gammactl/dont-need-wlroots.diff
> @@ -0,0 +1,20 @@
> +diff --git a/meson.build b/meson.build
> +index 5253f52..f5ff82e 100644
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -6,7 +6,6 @@ project(

shoudlnt this be applied upstream if they dont use it ?
