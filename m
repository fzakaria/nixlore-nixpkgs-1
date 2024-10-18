From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-bsp-layout: init at 2.1.0
Date: Fri, 18 Oct 2024 12:39:49 +0000
Message-ID: <349430.rc1806427043@nixpkgs.nixlore.dev>
In-Reply-To: <349430.patch.a1cba1a4a1fb@nixpkgs.nixlore.dev>
References: <349430@nixpkgs.nixlore.dev> <349430.patch.a1cba1a4a1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349430#discussion_r1806427043
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river-bsp-layout/package.nix b/pkgs/by-name/ri/river-bsp-layout/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-LRVZPAS4V5PtrqyOkKUfrZuwLqPZbLoyjn2DPxCFE2o=";
> +  };
> +
> +  cargoHash = "sha256-CtVyRwfIS8R48LUecKXoak+HHB5yNZ5RgguIWOhyFA8=";
> +
> +  meta = with lib; {
> +    description = "https://github.com/areif-dev/river-bsp-layout";

```suggestion
    homepage = "https://github.com/areif-dev/river-bsp-layout";
```

Please do also include a description, but the github url would be the homepage.
