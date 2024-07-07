From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi-horus: init at 1.1.9
Date: Sun, 07 Jul 2024 19:06:11 +0000
Message-ID: <324154.rc1667747500@nixpkgs.nixlore.dev>
In-Reply-To: <324154.patch.9e280bc0f3ec@nixpkgs.nixlore.dev>
References: <324154@nixpkgs.nixlore.dev> <324154.patch.9e280bc0f3ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324154#discussion_r1667747500
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/horus/default.nix b/pkgs/applications/video/kodi/addons/horus/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildKodiAddon, fetchzip, kodi-six }:
> +
> +buildKodiAddon rec {
> +  pname = "horus";
> +  namespace = "script.module.horus";
> +  version = "1.1.9";
> +  src = fetchzip {
> +    url = "https://github.com/gtkingbuild/Repo-GTKing/raw/master/omega/zips/${namespace}/${namespace}-${version}.zip";

🫠

this doesn't get automatically updated by our scripts then
i can't find a repo dedicated for just this addon... i am guessing it doesn't exist?
