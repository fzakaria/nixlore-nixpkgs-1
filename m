From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julec: init at 0.1.3
Date: Sat, 08 Feb 2025 16:06:37 +0000
Message-ID: <379891.rc1947860868@nixpkgs.nixlore.dev>
In-Reply-To: <379891@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891#discussion_r1947860868
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/julec/package.nix b/pkgs/build-support/julec/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    cp -R std $out/lib/jule/std
> +    cp -R bin $out/lib/jule/bin
> +    ln -s $out/lib/jule/bin/${finalAttrs.pname} $out/bin/${finalAttrs.pname}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

remove with lib;
