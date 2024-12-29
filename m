From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtz: init at 2.7.0-rc7-1.43
Date: Sun, 29 Dec 2024 22:34:33 +0000
Message-ID: <367971.rc1899202569@nixpkgs.nixlore.dev>
In-Reply-To: <367971.rc1899068813@nixpkgs.nixlore.dev>
References: <367971@nixpkgs.nixlore.dev> <367971.rc1899068813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367971#discussion_r1899202569
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +wsjtx.overrideAttrs (old: rec {
> +  pname = "wsjtz";
> +  version = "2.7.0-rc7-1.43";
> +
> +  src = fetchzip {
> +    url = "https://psychz.dl.sourceforge.net/project/wsjt-z/Source/${pname}-${version}.zip";

Is it okay to use the version number? Or should that be hardcoded as well?
