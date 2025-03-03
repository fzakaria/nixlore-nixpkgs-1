From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Mon, 03 Mar 2025 11:13:33 +0000
Message-ID: <375328.rc1977329034@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1975259335@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1975259335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1977329034
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +        '';
> +      };
> +    in
> +    ''
> +      runHook preInstall
> +
> +      mkdir -p $out/{bin,share/xrsh}
> +      cp -r -t $out/share/xrsh index.html src xrsh.ico xrsh.svg

You pushed to the new commit that dropped the file, but also added the file to the list of files to be copied here. Please drop it again.

Edit: Nvm, sorry.
