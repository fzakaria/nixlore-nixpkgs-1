From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmodman: init at 0.2.3
Date: Wed, 22 Nov 2023 18:37:07 +0000
Message-ID: <266887.rc1402530483@nixpkgs.nixlore.dev>
In-Reply-To: <266887.patch.dafdde4ccdf7@nixpkgs.nixlore.dev>
References: <266887@nixpkgs.nixlore.dev> <266887.patch.dafdde4ccdf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266887#discussion_r1402530483
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmodman/package.nix b/pkgs/by-name/dm/dmodman/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    # fix test that broke when a field became optional
> +    (fetchpatch {
> +      url = "https://github.com/dandels/dmodman/commit/dad568ddc121172c47807dcb39534becaba98684.diff";
> +      hash = "sha256-W/XlYYtT0vr1QjSixG75Q+Y+XNjOK6jSqvBMB1qbqvk=";
> +    })
> +  ];
> +
> +  cargoSha256 = "sha256-ecchFPJBVsJZZ5rVYsjiJUrgm3rBdO+iU8JtuQ4PTN0=";

```suggestion
  cargoHash = "sha256-ecchFPJBVsJZZ5rVYsjiJUrgm3rBdO+iU8JtuQ4PTN0=";
```
