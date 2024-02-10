From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theharvester: add ujson dependency
Date: Sat, 10 Feb 2024 08:20:48 +0000
Message-ID: <287622.rc1485012391@nixpkgs.nixlore.dev>
In-Reply-To: <287622.rc1485005553@nixpkgs.nixlore.dev>
References: <287622@nixpkgs.nixlore.dev> <287622.rc1485005553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287622#discussion_r1485012391
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/theharvester/default.nix b/pkgs/tools/security/theharvester/default.nix
> @@ -47,6 +47,7 @@ python3.pkgs.buildPythonApplication rec {
>      shodan
>      slowapi
>      starlette
> +    ujson

I don't understand why it is not found when I launch the application... UP: it was missing in 23.11
