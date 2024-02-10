From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degate: init at 2.0.0
Date: Sat, 10 Feb 2024 16:51:39 +0000
Message-ID: <279656.rc1485198088@nixpkgs.nixlore.dev>
In-Reply-To: <279656.patch.b5dfa01e6781@nixpkgs.nixlore.dev>
References: <279656@nixpkgs.nixlore.dev> <279656.patch.b5dfa01e6781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279656#discussion_r1485198088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/degate/default.nix b/pkgs/applications/science/electronics/degate/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    owner = "DegateCommunity";
> +    repo = "Degate";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-INoA3Z6ya03ZMn6E+nOCkXZLoxoo2WgPDw9v5miI09A=";
> +  };
> +
> +  patches = [
> +    # bump bundled catch2 to avoid incompatibility with modern glibc

Can we easily debundle that?
