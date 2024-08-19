From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/qtile: test extraPackages and qtile-extras
Date: Mon, 19 Aug 2024 23:17:01 +0000
Message-ID: <316208.rc1722498589@nixpkgs.nixlore.dev>
In-Reply-To: <316208.patch.78b1309ad436@nixpkgs.nixlore.dev>
References: <316208@nixpkgs.nixlore.dev> <316208.patch.78b1309ad436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316208#discussion_r1722498589
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qtile/default.nix b/nixos/tests/qtile/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +        dontUnpack = true;
> +        dontBuild = true;
> +
> +        installPhase = ''
> +          mkdir -p $out
> +          cp config.py $out/config.py
> +        '';
> +      };

```suggestion
      });
```
