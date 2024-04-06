From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add loco-cli
Date: Sat, 06 Apr 2024 15:14:00 +0000
Message-ID: <301911.rc1554626754@nixpkgs.nixlore.dev>
In-Reply-To: <301911.patch.52d326729054@nixpkgs.nixlore.dev>
References: <301911@nixpkgs.nixlore.dev> <301911.patch.52d326729054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301911#discussion_r1554626754
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loco-cli/package.nix b/pkgs/by-name/lo/loco-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  sourceRoot = "source/loco-cli";
> +
> +  cargoSha256 = lib.fakeSha256;

Please replace this with the actual hash!
