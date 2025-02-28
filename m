From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Fri, 28 Feb 2025 12:38:19 +0000
Message-ID: <375328.rc1975344296@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1975259335@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1975259335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1975344296
X-GitHub-Login: coderofsalvation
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

 (its not used in any way) it was a symlink for local development.
I'll add it to .gitignore and push an update.
This will mean that I'll update the hashes anyways.
