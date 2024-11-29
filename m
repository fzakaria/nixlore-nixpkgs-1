From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chainsaw 2.9.2 -> 2.10.1
Date: Fri, 29 Nov 2024 01:49:00 +0000
Message-ID: <360011.rc1862826436@nixpkgs.nixlore.dev>
In-Reply-To: <360011.patch.79466231490c@nixpkgs.nixlore.dev>
References: <360011@nixpkgs.nixlore.dev> <360011.patch.79466231490c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360011#discussion_r1862826436
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chainsaw/package.nix b/pkgs/by-name/ch/chainsaw/package.nix
> @@ -35,5 +35,4 @@ rustPlatform.buildRustPackage rec {
>      license = licenses.gpl3Only;
>      maintainers = with maintainers; [ fab ];
>      mainProgram = "chainsaw";
> -  };
> -}
> +  };

You removed the `}` matching `rustPlatform.buildRustPackage rec {`.
