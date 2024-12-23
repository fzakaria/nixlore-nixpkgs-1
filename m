From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape-extensions.inkstitch: fix editor opening
Date: Mon, 23 Dec 2024 04:10:27 +0000
Message-ID: <366606.rc1895219791@nixpkgs.nixlore.dev>
In-Reply-To: <366606.rc1895202825@nixpkgs.nixlore.dev>
References: <366606@nixpkgs.nixlore.dev> <366606.rc1895202825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366606#discussion_r1895219791
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
> @@ -51,6 +51,11 @@ python3.pkgs.buildPythonApplication {
>  
>    inherit dependencies;
>  
> +  env = {
> +    # to overwrite version string
> +    GITHUB_REF = "${version}";

adjusted in e74bd37a8c15f1c96e8f9c8e5728438dafcce4c2
