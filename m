From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Tue, 08 Apr 2025 06:44:52 +0000
Message-ID: <396754.rc2032498205@nixpkgs.nixlore.dev>
In-Reply-To: <396754.rc2032097408@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev> <396754.rc2032097408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#discussion_r2032498205
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "colcon";
> +    repo = "colcon-core";
> +    tag = version;
> +    hash = "sha256-R/TVHPT305PwaVSisP0TtbgjCFBwCZkXOAgkYhCKpyY=";
> +  };
> +
> +  format = "setuptools";

done
