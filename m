From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Fri, 20 Jun 2025 22:32:46 +0000
Message-ID: <402555.rc2159730760@nixpkgs.nixlore.dev>
In-Reply-To: <402555.rc2089523604@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev> <402555.rc2089523604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#discussion_r2159730760
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +              rsync
> +              python3
> +            ]
> +          }
> +        fi
> +      done
> +  '';
> +

The version is patched in with the install script, so I've changed the expression to use the script. The perl code to resolve absolute paths is failing so I patched that: lmk if there is a better fix. The update script tests fine.
