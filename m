From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammactl: don't need wlroots
Date: Sat, 25 Nov 2023 22:07:53 +0000
Message-ID: <269975.rc1405244363@nixpkgs.nixlore.dev>
In-Reply-To: <269975.rc1405211393@nixpkgs.nixlore.dev>
References: <269975@nixpkgs.nixlore.dev> <269975.rc1405211393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269975#discussion_r1405244363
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

are you fixing  the package to get rid of an old wlroots derivation or do you actually use the package ? just curious if there is some active fork, anyway last commit is from 2021 so i suppose it's recent enough.
