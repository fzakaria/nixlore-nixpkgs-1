From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbconvert: init at 1.0.4
Date: Mon, 04 Nov 2024 10:43:24 +0000
Message-ID: <350741.rc1827529562@nixpkgs.nixlore.dev>
In-Reply-To: <350741.patch.e7e66352e9c5@nixpkgs.nixlore.dev>
References: <350741@nixpkgs.nixlore.dev> <350741.patch.e7e66352e9c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350741#discussion_r1827529562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbconvert/package.nix b/pkgs/by-name/cb/cbconvert/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      name = "update-dependencies-2.patch";
> +      url = "https://github.com/gen2brain/cbconvert/commit/74c5de699413e95133f97666b64a1866f88fedd5.patch";
> +      hash = "sha256-rrJsYJHcfNWF90vwUAT3J/gqg22e1gk6I48LsTrYbmU=";
> +    })
> +  ];
> +
> +  vendorHash = "sha256-aVInsWvygNH+/h7uQs4hAPOO2gsSkBx+tI+TK77M/hg=";
> +  modRoot = "cmd/${pname}";

```suggestion
  modRoot = "cmd/cbconvert";
```
