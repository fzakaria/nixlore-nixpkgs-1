From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hydra: 2024-08-20 -> 0-unstable-2024-08-27
Date: Thu, 29 Aug 2024 05:20:24 +0000
Message-ID: <338097.rc1735582839@nixpkgs.nixlore.dev>
In-Reply-To: <338097.patch.747060f364ec@nixpkgs.nixlore.dev>
References: <338097@nixpkgs.nixlore.dev> <338097.patch.747060f364ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338097#discussion_r1735582839
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
> @@ -48,6 +47,8 @@
>  }:
>  
>  let
> +  nix = nixVersions.nix_2_22;

It would be nice if we could still override nix, sometimes I use an overlay to quickly verify some hydra patches and it could happen that nix also needed overriding then. Of course `nixVersions.nix_2_22 = nixVersions.nix_2_24` might work, but it doesn't feel great...

Not the highest priority, we can let it go if we don't find a satisfactory solution.
