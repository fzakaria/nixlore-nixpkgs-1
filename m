From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubefetch: init at 0.7.2
Date: Sat, 18 May 2024 23:28:07 +0000
Message-ID: <312735.rc1605911362@nixpkgs.nixlore.dev>
In-Reply-To: <312735.rc1605899206@nixpkgs.nixlore.dev>
References: <312735@nixpkgs.nixlore.dev> <312735.rc1605899206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312735#discussion_r1605911362
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kubefetch/default.nix b/pkgs/tools/misc/kubefetch/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Neofetch for Kubernetes Clusters";
> +    longDescription = ''
> +      A neofetch-like tool to show info about your Kubernetes Cluster.
> +    '';
> +    homepage = "https://github.com/jkulzer/kubefetch";
> +    platforms = platforms.all;

I assume that platforms.all is the assumed default now? (Been a bit since I have done a new package)
