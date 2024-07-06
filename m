From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstwriter: init at 0.1
Date: Sat, 06 Jul 2024 14:07:32 +0000
Message-ID: <323987.rc1667372352@nixpkgs.nixlore.dev>
In-Reply-To: <323987.patch.ff4904b7a7af@nixpkgs.nixlore.dev>
References: <323987@nixpkgs.nixlore.dev> <323987.patch.ff4904b7a7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323987#discussion_r1667372352
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typstwriter/package.nix b/pkgs/by-name/ty/typstwriter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ];
> +  };
> +
> +  pythonImportsCheck = [ "typstwriter" ];
> +
> +  meta = {
> +    changelog = "https://github.com/Bzero/typstwriter/releases/tag/V${version}";
> +    description = "An integrated editor for the typst typesetting system";

```suggestion
    description = "Integrated editor for the typst typesetting system";
```

Guess what? Our contribution guidelines has changed! https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
