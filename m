From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poezio: 0.13.1 -> 0.14; add missing dependencies
Date: Sat, 08 Jun 2024 13:59:14 +0000
Message-ID: <316582.rc1632048363@nixpkgs.nixlore.dev>
In-Reply-To: <316582.rc1632047311@nixpkgs.nixlore.dev>
References: <316582@nixpkgs.nixlore.dev> <316582.rc1632047311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316582#discussion_r1632048363
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/poezio/default.nix b/pkgs/applications/networking/instant-messengers/poezio/default.nix
> @@ -42,10 +42,14 @@ python3.pkgs.buildPythonApplication rec {
>      "poezio"
>    ];
>  
> +  preCheck = ''
> +    rm -r poezio
> +  '';

added a comment above preCheck to say as much.
