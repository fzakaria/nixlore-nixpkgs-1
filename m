From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Wed, 13 May 2026 20:37:48 +0000
Message-ID: <409878.rc3237299629@nixpkgs.nixlore.dev>
In-Reply-To: <409878.patch.63fd999ec40a@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.patch.63fd999ec40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3237299629
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +  pname = "lasuite-drive";
> +  pyproject = true;
> +  inherit version src;
> +
> +  sourceRoot = "${finalAttrs.src.name}/src/backend";
> +
> +  patches = [
> +    # Support configuration throught environment variables for SECURE_*

What's the plan to upstream this?
