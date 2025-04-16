From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rook-ceph: init at 0.9.3
Date: Wed, 16 Apr 2025 20:21:50 +0000
Message-ID: <398797.rc2047688618@nixpkgs.nixlore.dev>
In-Reply-To: <398797.rc2047223863@nixpkgs.nixlore.dev>
References: <398797@nixpkgs.nixlore.dev> <398797.rc2047223863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398797#discussion_r2047688618
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  #     ''
> +  #       installShellCompletion --cmd kubectl-rook-ceph \
> +  #       --bash <(${emulator} $out/bin/kubectl-rook-ceph completion bash) \
> +  #       --fish <(${emulator} $out/bin/kubectl-rook-ceph completion fish) \
> +  #       --zsh <(${emulator} $out/bin/kubectl-rook-ceph completion zsh)
> +  #     ''
> +  #   );
> +

Good idea, implemented!
