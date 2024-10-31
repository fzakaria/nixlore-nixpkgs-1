From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_edgedb:_5.4.1_=E2=86=92_5.5.2?=
Date: Thu, 31 Oct 2024 08:57:41 +0000
Message-ID: <351464.rc1824102639@nixpkgs.nixlore.dev>
In-Reply-To: <351464.patch.45e0a9f6bcee@nixpkgs.nixlore.dev>
References: <351464@nixpkgs.nixlore.dev> <351464.patch.45e0a9f6bcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351464#discussion_r1824102639
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
> @@ -19,24 +19,28 @@
> [...]
>      repo = "edgedb-cli";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-qythVPcNijYmdH/IvyoYZIB8WfYiB8ByYLz+VuWGRAM=";
> +    hash = "sha256-CSs1Ql0zsGgSmZrlZIfj2pJdtAax7HUlfCq8oTbReng=";
>      fetchSubmodules = true;
>    };
>  
> +  # When upgrading, please include a line with a link to the diff

I would remove this, as this is not edgedb specific requirement but nixpkgs 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions
