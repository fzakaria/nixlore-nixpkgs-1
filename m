From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm-mapkubeapis: init at 0.4.1
Date: Wed, 01 May 2024 21:57:15 +0000
Message-ID: <301933.rc1586869279@nixpkgs.nixlore.dev>
In-Reply-To: <301933.patch.b26ccee60e3c@nixpkgs.nixlore.dev>
References: <301933@nixpkgs.nixlore.dev> <301933.patch.b26ccee60e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301933#discussion_r1586869279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
> @@ -14,4 +13,5 @@
>  
>    helm-unittest = callPackage ./helm-unittest.nix { };
>  
> +  helm-mapkubeapis = callPackage ./helm-mapkubeapis.nix { };

Please keep the file alphabetically sorted
