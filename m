From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-list: init at 2.3
Date: Sat, 26 Oct 2024 20:40:05 +0000
Message-ID: <351468.rc1817925726@nixpkgs.nixlore.dev>
In-Reply-To: <351468.patch.58893dc7e136@nixpkgs.nixlore.dev>
References: <351468@nixpkgs.nixlore.dev> <351468.patch.58893dc7e136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351468#discussion_r1817925726
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btrfs-list/package.nix b/pkgs/by-name/bt/btrfs-list/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "speed47";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-cWzDRop0cyrjVIJzuZxTqELgec66GiPAUJY1xIBr3OY=";
> +  };
> +
> +  buildInputs = [ btrfs-progs ];

I don't think this is working as intended, this isn't used in the output.
