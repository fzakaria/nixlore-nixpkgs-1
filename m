From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Fri, 28 Feb 2025 15:24:06 +0000
Message-ID: <375328.rc1975594502@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1975538417@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1975538417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1975594502
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      cp -r -t $out/share/xrsh index.html src xrsh.js xrsh.ico xrsh.svg
> +
> +      makeWrapper ${lib.getExe launcher} $out/bin/xrsh \
> +        --add-flags "${placeholder "out"}/share/xrsh/src"
> +
> +      runHook postInstall
> +    '';
> +

thanks! done
