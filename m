From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevela: init 1.9.8
Date: Wed, 27 Dec 2023 23:04:20 +0000
Message-ID: <274721.rc1437285888@nixpkgs.nixlore.dev>
In-Reply-To: <274721.patch.98d566454654@nixpkgs.nixlore.dev>
References: <274721@nixpkgs.nixlore.dev> <274721.patch.98d566454654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274721#discussion_r1437285888
X-GitHub-Login: bryanasdev000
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

Maybe add "github.com/oam-dev/kubevela/version.GitRevision=undefined" like https://github.com/kubevela/kubevela/blob/62efa9c78744070aa3cbdf097d4440610f15ffb9/Dockerfile#L30 too?
