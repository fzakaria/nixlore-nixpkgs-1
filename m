From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevela: init 1.9.8
Date: Wed, 10 Jan 2024 09:02:31 +0000
Message-ID: <274721.rc1447073211@nixpkgs.nixlore.dev>
In-Reply-To: <274721.patch.98d566454654@nixpkgs.nixlore.dev>
References: <274721@nixpkgs.nixlore.dev> <274721.patch.98d566454654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274721#discussion_r1447073211
X-GitHub-Login: bryanasdev000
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

Sorry for the delay, but 1.9.8 is out.

https://github.com/kubevela/kubevela/releases/tag/v1.9.8
