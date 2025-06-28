From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sat, 28 Jun 2025 20:59:10 +0000
Message-ID: <418925.rc2173523920@nixpkgs.nixlore.dev>
In-Reply-To: <418925.patch.2f7be1c414cb@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.patch.2f7be1c414cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2173523920
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/gesellkammer/pyliblo3/";
> +    description = "Python wrapper for the liblo OSC library";
> +    changelog = "https://github.com/gesellkammer/pyliblo3/blob/${src.tag}/NEWS";
> +    license = lib.licenses.lgpl21Only;

According to `COPYING` in the root of the repository and various license headers in files (where existent) this should be `lgpl21Plus`, since it is licensed as "either version 2.1 of the License, or (at your option) any later version."
