From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: allow overriding go derivations
Date: Wed, 18 Dec 2024 20:42:02 +0000
Message-ID: <365896.rc1890811837@nixpkgs.nixlore.dev>
In-Reply-To: <365896.rc1890094786@nixpkgs.nixlore.dev>
References: <365896@nixpkgs.nixlore.dev> <365896.rc1890094786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365896#discussion_r1890811837
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
> @@ -261,67 +266,71 @@ let
> [...]
> -      popd
> -    '';
> -
> -    meta = baseMeta // {
> -      description = "Various binaries that get packaged into the final k3s binary";
> -    };
> -  };
> +  k3sBin =

That's fine for me
