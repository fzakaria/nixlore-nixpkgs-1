From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubecolor: 0.3.3 -> 0.4.0, and fix included packages
Date: Mon, 16 Sep 2024 12:31:11 +0000
Message-ID: <339640.rc1761058866@nixpkgs.nixlore.dev>
In-Reply-To: <339640.patch.aa675a6c32d4@nixpkgs.nixlore.dev>
References: <339640@nixpkgs.nixlore.dev> <339640.patch.aa675a6c32d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339640#discussion_r1761058866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubecolor/default.nix b/pkgs/applications/networking/cluster/kubecolor/default.nix
> @@ -2,19 +2,23 @@
> [...]
>  buildGoModule rec {
>    pname = "kubecolor";
> -  version = "0.3.3";
> +  version = "0.4.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;

We should replace pname here with the kubecolor string literal with the next update
