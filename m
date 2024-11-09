From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmars: init at 0.9.4
Date: Sat, 09 Nov 2024 21:51:41 +0000
Message-ID: <347177.rc1835533445@nixpkgs.nixlore.dev>
In-Reply-To: <347177.patch.98cf6cd0b5f0@nixpkgs.nixlore.dev>
References: <347177@nixpkgs.nixlore.dev> <347177.patch.98cf6cd0b5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347177#discussion_r1835533445
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmars/package.nix b/pkgs/by-name/pm/pmars/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "http://www.koth.org/pmars/pmars-${finalAttrs.version}.zip";
> +    hash = "sha256-68zsH9HWWp13pozjMajayS/VhY8iTosUp1CvcAmj/dE=";
> +  };
> +
> +  patches = [
> +    # redefinition of 'round' as different kind of symbol

documentation nit: does this prevent any error? right now it wasn't super clear to me why this patch was here
