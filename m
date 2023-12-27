From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevela: init 1.9.8
Date: Wed, 27 Dec 2023 23:41:42 +0000
Message-ID: <274721.rc1437294228@nixpkgs.nixlore.dev>
In-Reply-To: <274721.rc1437285888@nixpkgs.nixlore.dev>
References: <274721@nixpkgs.nixlore.dev> <274721.rc1437285888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274721#discussion_r1437294228
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubevela/default.nix b/pkgs/applications/networking/cluster/kubevela/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    hash = "sha256-vkq4XuSE+DeCMRBR7Z276TJIpOi0qEop7FBD2PPiQN4=";
> +  };
> +
> +  vendorHash = "sha256-rtzPrbjIhxDUcOZOht0PKidCacvTYUNeNUbisgKKR2A=";
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/oam-dev/kubevela/version.VelaVersion=${version}"

First, thanks for the review.
I could add it but `GitRevision=undefined` does not seem to make a meaningful difference.
