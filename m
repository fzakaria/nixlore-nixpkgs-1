From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Wed, 08 Jan 2025 18:20:32 +0000
Message-ID: <372184.rc1907609573@nixpkgs.nixlore.dev>
In-Reply-To: <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev> <372184.patch.f8172fad4641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#discussion_r1907609573
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igir/package.nix b/pkgs/by-name/ig/igir/package.nix
> @@ -1,47 +1,35 @@
> [...]
> -    description = "Video game ROM collection manager to help filter, sort, patch, archive, and report on collections on any OS";
> +    description =
> +      "Video game ROM collection manager to help filter, sort, patch, archive, and report on collections on any OS";
>      mainProgram = "igir";
>      homepage = "https://igir.io";
>      changelog = "https://github.com/emmercm/igir/releases/tag/${src.rev}";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ ];

```suggestion
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ ];
```
