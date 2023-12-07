From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treecat: init at 1.0.2-unstable-2023-11-28
Date: Thu, 07 Dec 2023 05:44:34 +0000
Message-ID: <271013.rc1418405519@nixpkgs.nixlore.dev>
In-Reply-To: <271013.rc1416544024@nixpkgs.nixlore.dev>
References: <271013@nixpkgs.nixlore.dev> <271013.rc1416544024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271013#discussion_r1418405519
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treecat/package.nix b/pkgs/by-name/tr/treecat/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      owner = "~sircmpwn";
> +      repo = "hare";
> +      rev = "d94f355481a320fb2aec13ef62cb3bfe2416f5e4";
> +      hash = "sha256-Mpl3VO4xvLCKHeYr/FPuS6jl8CkyeqDz18mQ6Zv05oc=";
> +    };
> +    # checkPhase needs the tzdata file added on the aforementioned PR.
> +    doCheck = false;
> +  })).override { harec = harec'; };

as you discussed in https://github.com/NixOS/nixpkgs/pull/271476#issuecomment-1843897863 it seems courteous to wait :)
