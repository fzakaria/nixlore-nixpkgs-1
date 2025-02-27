From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion-app: 0.0.18 -> unstable-2025-02-20
Date: Thu, 27 Feb 2025 17:16:39 +0000
Message-ID: <385594.rc1974021390@nixpkgs.nixlore.dev>
In-Reply-To: <385594.rc1974003775@nixpkgs.nixlore.dev>
References: <385594@nixpkgs.nixlore.dev> <385594.rc1974003775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385594#discussion_r1974021390
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -6,15 +6,18 @@
> [...]
>  
> +let
> +  prevVersion = "0.0.19";
> +in
>  python3.pkgs.buildPythonApplication rec {
>    pname = "lenovo-legion-app";
> -  version = "0.0.18";
> +  version = "unstable-2025-02-20";

It must start with a digit. https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
