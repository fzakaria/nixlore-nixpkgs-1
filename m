From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndstrim: init at 0.2.1
Date: Wed, 13 Mar 2024 12:49:50 +0000
Message-ID: <295353.rc1523191541@nixpkgs.nixlore.dev>
In-Reply-To: <295353.patch.e908c6a0e666@nixpkgs.nixlore.dev>
References: <295353@nixpkgs.nixlore.dev> <295353.patch.e908c6a0e666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295353#discussion_r1523191541
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndstrim/package.nix b/pkgs/by-name/nd/ndstrim/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      hash = "sha256-HsCc5un9dg0gRkRjwxtjms0cugqWhcTthGfcF50EgYA=";
> +    })
> +  ];
> +
> +  cargoHash = "sha256-k5SlsIWHEZaYwk5cmLb1QMs3lk0VGGwiGd1TSQJC3Ss=";
> +
> +  # TODO: remove this after upstream merge above patch.
> +  # Without it it results in the following error:

```suggestion
  # Without the workaround below the build results in the following error:
```
