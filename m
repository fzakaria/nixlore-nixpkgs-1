From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rook-ceph: init at 0.9.3
Date: Tue, 15 Apr 2025 18:59:03 +0000
Message-ID: <398797.rc2045271169@nixpkgs.nixlore.dev>
In-Reply-To: <398797.patch.b7e9eb8362d8@nixpkgs.nixlore.dev>
References: <398797@nixpkgs.nixlore.dev> <398797.patch.b7e9eb8362d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398797#discussion_r2045271169
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  postInstall = ''
> +    ln -s $out/bin/cmd $out/bin/kubectl-rook-ceph
> +  '';
> +
> +  meta = {
> +    description = "Krew plugin to run kubectl commands with rook-ceph";
> +    mainProgram = "rook-ceph";

either the binary should be renamed or this should be changed to `kubectl-rook-ceph`
