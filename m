From: "gesperon" <gesperon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion-app: 0.0.18 -> unstable-2025-02-20
Date: Thu, 27 Feb 2025 17:12:38 +0000
Message-ID: <385594.rc1974015643@nixpkgs.nixlore.dev>
In-Reply-To: <385594.rc1974003775@nixpkgs.nixlore.dev>
References: <385594@nixpkgs.nixlore.dev> <385594.rc1974003775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385594#discussion_r1974015643
X-GitHub-Login: gesperon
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

I find that confusing: `0.0.19` is tag `0.0.19` and `unstable-2025-02-20` is the commit from that date. Those two are complete different versions. So which package is it: `0.0.19` or `unstable-2025-02-20` ?

More over the package is actually build from "unstable-2025-02-20" commit, not from "0.0.19" tag.
