From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 2.3.0 -> 2.6.0
Date: Mon, 17 Feb 2025 08:34:07 +0000
Message-ID: <382604.rc1957812160@nixpkgs.nixlore.dev>
In-Reply-To: <382604.rc1957800882@nixpkgs.nixlore.dev>
References: <382604@nixpkgs.nixlore.dev> <382604.rc1957800882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382604#discussion_r1957812160
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -96,42 +109,32 @@ pythonpkgs.buildPythonApplication rec {
> [...]
> -      --set LD_LIBRARY_PATH "${crfpp}/lib" \
> -      --set STATIC_FILES "${frontend}" \
> -      --set PATH "${lib.makeBinPath [ crfpp ]}"
> -
> -    makeWrapper ${init_db} $out/libexec/init_db \
> -      --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath dependencies}" \
> -      --set OUT "$out"
> -  '';

Yes this change was done with `nixfmt nixpkgs-unstable-2024-12-04`.
