From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kahip: init at 3.18
Date: Sun, 20 Apr 2025 16:01:02 +0000
Message-ID: <400133.rc2051755862@nixpkgs.nixlore.dev>
In-Reply-To: <400133.patch.9c1b7551e61a@nixpkgs.nixlore.dev>
References: <400133@nixpkgs.nixlore.dev> <400133.patch.9c1b7551e61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400133#discussion_r2051755862
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kahip/package.nix b/pkgs/by-name/ka/kahip/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      hash = "sha256-m3F1x1MeUO5BO/ZFCTwsOzNZtzPiH1XcPVFD2HWReAk=";
> +    })
> +  ];
> +
> +  nativeBuildInputs =
> +    [ cmake ]
> +    ++ lib.optionals pythonSupport [
> +      python3

```suggestion
      python3Packages.python
```
