From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panvimdoc: init at 4.0.1
Date: Sat, 22 Jun 2024 22:01:34 +0000
Message-ID: <321839.rc1649800960@nixpkgs.nixlore.dev>
In-Reply-To: <321839.patch.2725312e0301@nixpkgs.nixlore.dev>
References: <321839@nixpkgs.nixlore.dev> <321839.patch.2725312e0301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321839#discussion_r1649800960
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panvimdoc/package.nix b/pkgs/by-name/pa/panvimdoc/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Write documentation in pandoc markdown. Generate documentation in vimdoc";
> +    homepage = "https://github.com/kdheepak/panvimdoc";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mrcjkb ];
> +    mainProgram = "panvimdoc";
> +  };

```suggestion
  meta = {
    description = "Write documentation in pandoc markdown. Generate documentation in vimdoc";
    homepage = "https://github.com/kdheepak/panvimdoc";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ mrcjkb ];
    mainProgram = "panvimdoc";
  };
```
new guidelines
