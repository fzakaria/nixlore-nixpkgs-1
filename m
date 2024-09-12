From: "Chili-Man" <Chili-Man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.15.4 -> 3.16.1
Date: Thu, 12 Sep 2024 17:36:00 +0000
Message-ID: <341294.rc1757302426@nixpkgs.nixlore.dev>
In-Reply-To: <341294.patch.c0111a90bbaa@nixpkgs.nixlore.dev>
References: <341294@nixpkgs.nixlore.dev> <341294.patch.c0111a90bbaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341294#discussion_r1757302426
X-GitHub-Login: Chili-Man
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

Would you mind updating it to the `3.16.1` version instead? There's a fix for a regression https://github.com/helm/helm/releases/tag/v3.16.1
