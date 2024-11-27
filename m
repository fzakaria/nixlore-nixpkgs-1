From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spsdk: 2.2.1 -> 2.4.0
Date: Wed, 27 Nov 2024 22:37:09 +0000
Message-ID: <359513.rc1861311448@nixpkgs.nixlore.dev>
In-Reply-To: <359513.rc1860902393@nixpkgs.nixlore.dev>
References: <359513@nixpkgs.nixlore.dev> <359513.rc1860902393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359513#discussion_r1861311448
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libuuu/default.nix b/pkgs/development/python-modules/libuuu/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = {
> +    description = "A python wraper for libuuu";
> +    homepage = "https://pypi.org/project/libuuu/";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    badPlatforms = [
> +      # The pypi archive does not contain the pre-built library for these platforms

Me neither... It doesn't look that straight-forward.
Do you think it could be done from `pkgs.uuu`'s derivation or we should do a separate `pkgs.libuuu` one ?
