From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rook-ceph: init at 0.9.3
Date: Thu, 17 Apr 2025 05:18:40 +0000
Message-ID: <398797.rc2048248235@nixpkgs.nixlore.dev>
In-Reply-To: <398797.rc2048064179@nixpkgs.nixlore.dev>
References: <398797@nixpkgs.nixlore.dev> <398797.rc2048064179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398797#discussion_r2048248235
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-stWuRej3ogGETLzVabMRfakoK358lJbK56/hjBh2k2M=";
> +  };
> +
> +  vendorHash = "sha256-fB3S946nv1uH9blek6w2EmmYYcdnBcEbmYELfPH9A04=";
> +
> +  postInstall = ''
> +    ln -s $out/bin/cmd $out/bin/kubectl-rook-ceph

Thanks, fixed!
