From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Tue, 08 Apr 2025 08:13:43 +0000
Message-ID: <396754.rc2032649282@nixpkgs.nixlore.dev>
In-Reply-To: <396754.rc2032634473@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev> <396754.rc2032634473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#discussion_r2032649282
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    hash = "sha256-R/TVHPT305PwaVSisP0TtbgjCFBwCZkXOAgkYhCKpyY=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    empy
> +    distlib

Please, fix the order (`distlib` before `empy`) both here and in the input list. Then we should be good to merge.
