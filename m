From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevela: init 1.9.8
Date: Wed, 10 Jan 2024 13:39:42 +0000
Message-ID: <274721.rc1447398992@nixpkgs.nixlore.dev>
In-Reply-To: <274721.rc1447073211@nixpkgs.nixlore.dev>
References: <274721@nixpkgs.nixlore.dev> <274721.rc1447073211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274721#discussion_r1447398992
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubevela/default.nix b/pkgs/applications/networking/cluster/kubevela/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, testers
> +, kubevela
> +, nix-update-script
> +}:
> +
> +buildGoModule rec {
> +  pname = "kubevela";
> +  version = "1.9.7";

Updated.
