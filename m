From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Wed, 14 May 2025 18:37:08 +0000
Message-ID: <402555.rc2089523604@nixpkgs.nixlore.dev>
In-Reply-To: <402555.patch.5b7798d764fb@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev> <402555.patch.5b7798d764fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#discussion_r2089523604
X-GitHub-Login: 0xda157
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

can be tested with `nix-update kraken2`
```suggestion

  passthru.updateScript = nix-update-script { };

```
