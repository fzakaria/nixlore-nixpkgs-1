From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Thu, 30 Jan 2025 21:18:23 +0000
Message-ID: <359496.rc1936310564@nixpkgs.nixlore.dev>
In-Reply-To: <359496.patch.bff45e560bcd@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev> <359496.patch.bff45e560bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1936310564
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notonoto-hs/package.nix b/pkgs/by-name/no/notonoto-hs/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    fontforge
> +    python3Packages.setuptools
> +  ];
> +
> +  buildInputs = with python3Packages; [
> +    fonttools
> +    ttfautohint-py
> +  ];

```suggestion
  buildInputs = [
    fontforge
    fonttools
    setuptools
    ttfautohint-py
  ];
```
