From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpt4all: 2.7.5 -> 2.8.0
Date: Sat, 25 May 2024 12:21:05 +0000
Message-ID: <314564.rc1614628905@nixpkgs.nixlore.dev>
In-Reply-To: <314564.patch.4705acc599ae@nixpkgs.nixlore.dev>
References: <314564@nixpkgs.nixlore.dev> <314564.patch.4705acc599ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314564#discussion_r1614628905
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8556,6 +8556,10 @@ with pkgs;
>  
>    gparted = callPackage ../tools/misc/gparted { };
>  
> +  gpt4all-cuda = gpt4all.override {

I dont think we should add this. Just override `gpt4all` and it's enough.
