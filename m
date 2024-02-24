From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kchat: init at 2.4.0
Date: Sat, 24 Feb 2024 12:23:27 +0000
Message-ID: <289983.rc1501438924@nixpkgs.nixlore.dev>
In-Reply-To: <289983.rc1501208821@nixpkgs.nixlore.dev>
References: <289983@nixpkgs.nixlore.dev> <289983.rc1501208821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289983#discussion_r1501438924
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kchat/package.nix b/pkgs/by-name/kc/kchat/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +appimageTools.wrapType2 rec {
> +  pname = "kchat";
> +  version = "2.4.0";
> +
> +  src = fetchurl {
> +    url = "https://download.storage5.infomaniak.com/${pname}/${pname}-desktop-${version}-linux-x86_64.AppImage";
> +    name = "${pname}-${version}.AppImage";

Updated :D 
Should I update the rest of the file ? Or it is only a problem for the fetchFromXXXX methods ?
