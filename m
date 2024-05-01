From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm-mapkubeapis: init at 0.4.1
Date: Wed, 01 May 2024 23:22:58 +0000
Message-ID: <301933.rc1586916305@nixpkgs.nixlore.dev>
In-Reply-To: <301933.rc1586869279@nixpkgs.nixlore.dev>
References: <301933@nixpkgs.nixlore.dev> <301933.rc1586869279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301933#discussion_r1586916305
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
> @@ -14,4 +13,5 @@
>  
>    helm-unittest = callPackage ./helm-unittest.nix { };
>  
> +  helm-mapkubeapis = callPackage ./helm-mapkubeapis.nix { };

It's not already sorted though hence why I added it to the bottom. Let me sort the file itself.
