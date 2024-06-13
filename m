From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrd: 4.4.2 -> 4.4.4; fix build
Date: Thu, 13 Jun 2024 11:25:50 +0000
Message-ID: <319522.rc1638046529@nixpkgs.nixlore.dev>
In-Reply-To: <319522.rc1638042663@nixpkgs.nixlore.dev>
References: <319522@nixpkgs.nixlore.dev> <319522.rc1638042663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319522#discussion_r1638046529
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irrd/package.nix b/pkgs/by-name/ir/irrd/package.nix
> @@ -119,8 +128,15 @@ py.pkgs.buildPythonPackage rec {
>      asgi-logger
>      wtforms-bootstrap5
>      email-validator
> +    jinja2
>    ] ++ py.pkgs.uvicorn.optional-dependencies.standard;
>  
> +  postPatch = ''

Done
