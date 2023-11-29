From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastel: add meta.mainProgram
Date: Wed, 29 Nov 2023 16:25:13 +0000
Message-ID: <270970.rc1409553320@nixpkgs.nixlore.dev>
In-Reply-To: <270970.patch.475ec06484ab@nixpkgs.nixlore.dev>
References: <270970@nixpkgs.nixlore.dev> <270970.patch.475ec06484ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270970#discussion_r1409553320
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pastel/default.nix b/pkgs/applications/misc/pastel/default.nix
> @@ -21,5 +21,6 @@ rustPlatform.buildRustPackage rec {
>      changelog = "https://github.com/sharkdp/pastel/releases/tag/v${version}";
>      license = with licenses; [ asl20 /* or */ mit ];
>      maintainers = with maintainers; [ davidtwco ];
> +    mainProgram = pname;

```suggestion
    mainProgram = "pastel";
```
