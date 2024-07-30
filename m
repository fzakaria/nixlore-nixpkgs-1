From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.misoc: unstable-2022-10-08 -> 0-unstable-2024-05-14
Date: Tue, 30 Jul 2024 00:04:19 +0000
Message-ID: <330928.rc1696109993@nixpkgs.nixlore.dev>
In-Reply-To: <330928.patch.b7fb6c386036@nixpkgs.nixlore.dev>
References: <330928@nixpkgs.nixlore.dev> <330928.patch.b7fb6c386036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330928#discussion_r1696109993
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/migen/default.nix b/pkgs/development/python-modules/migen/default.nix
> @@ -1,31 +1,36 @@
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = " A Python toolbox for building complex digital hardware";
>      homepage = "https://m-labs.hk/migen";
> -    license = licenses.bsd2;
> -    maintainers = with maintainers; [ l-as ];
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ l-as ];

Maybe add yourself?
