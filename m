From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rook-ceph: init at 0.9.3
Date: Tue, 15 Apr 2025 20:15:56 +0000
Message-ID: <398797.rc2045406459@nixpkgs.nixlore.dev>
In-Reply-To: <398797.rc2045272664@nixpkgs.nixlore.dev>
References: <398797@nixpkgs.nixlore.dev> <398797.rc2045272664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398797#discussion_r2045406459
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-stWuRej3ogGETLzVabMRfakoK358lJbK56/hjBh2k2M=";
> +  };
> +
> +  vendorHash = "sha256-fB3S946nv1uH9blek6w2EmmYYcdnBcEbmYELfPH9A04=";
> +
> +  postInstall = ''
> +    ln -s $out/bin/cmd $out/bin/kubectl-rook-ceph
> +  '';

I've added the build instructions in the code but commented out, let me know if this is a good idea or if it should just be removed.
