From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Fri, 12 Jul 2024 17:54:59 +0000
Message-ID: <311189.rc1676287974@nixpkgs.nixlore.dev>
In-Reply-To: <311189.patch.e69e59cbced2@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev> <311189.patch.e69e59cbced2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#discussion_r1676287974
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
> @@ -94,7 +98,7 @@ let
>      homepage = "https://localsend.org/";
>      license = licenses.mit;
>      mainProgram = "localsend";
> -    maintainers = with maintainers; [ sikmir linsui ];
> +    maintainers = with maintainers; [ sikmir linsui pandapip1 ];

Probably should add @Luis-Licea here too
