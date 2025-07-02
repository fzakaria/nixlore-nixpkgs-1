From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json2kdl: init at 0.2.0
Date: Wed, 02 Jul 2025 07:37:50 +0000
Message-ID: <421700.rc2179348315@nixpkgs.nixlore.dev>
In-Reply-To: <421700.patch.59091e107b93@nixpkgs.nixlore.dev>
References: <421700@nixpkgs.nixlore.dev> <421700.patch.59091e107b93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421700#discussion_r2179348315
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1074,6 +1074,14 @@ lib.mapAttrs mkLicense (
> [...]
>  
> +    nvpl7Plus = {
> +      shortName = "NVPLv7+";
> +      fullName = "Nonviolent Public License v7 or later";
> +      url = "https://git.pixie.town/thufie/npl-builder/src/branch/main/nvpl.md";
> +      free = false;
> +      redistributable = true;
> +    };

Add the licence in a separate commit, preceding the new package
