From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.15.4 -> 3.16.1
Date: Sun, 15 Sep 2024 02:05:29 +0000
Message-ID: <341294.rc1759942173@nixpkgs.nixlore.dev>
In-Reply-To: <341294.rc1757302426@nixpkgs.nixlore.dev>
References: <341294@nixpkgs.nixlore.dev> <341294.rc1757302426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341294#discussion_r1759942173
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -9,15 +9,15 @@
>  
>  buildGoModule rec {
>    pname = "kubernetes-helm";
> -  version = "3.15.4";
> +  version = "3.16.0";

thanks @Chili-Man :) I've just sent the bump
