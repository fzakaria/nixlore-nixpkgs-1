From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json2kdl: init at 0.2.0
Date: Wed, 02 Jul 2025 07:42:06 +0000
Message-ID: <421700.rc2179356801@nixpkgs.nixlore.dev>
In-Reply-To: <421700.patch.e4c8262dd4e5@nixpkgs.nixlore.dev>
References: <421700@nixpkgs.nixlore.dev> <421700.patch.e4c8262dd4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421700#discussion_r2179356801
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2kdl/package.nix b/pkgs/by-name/js/json2kdl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    description = "Program that converts JSON files to KDL";
> +    homepage = "https://github.com/AgathaSorceress/json2kdl";
> +    license = lib.licenses.nvpl7Plus;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [
> +        feathecutie
> +        kiara

1. OP, format with nixfmt (or at least simply reindent thr range)
2. @feathecutie do you consent to be added?
