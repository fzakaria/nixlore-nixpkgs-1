From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Mon, 06 Jan 2025 02:27:58 +0000
Message-ID: <370949.rc1903504345@nixpkgs.nixlore.dev>
In-Reply-To: <370949.patch.75f5ce8906b8@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev> <370949.patch.75f5ce8906b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#discussion_r1903504345
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
> @@ -176,6 +168,8 @@ stdenv.mkDerivation rec {
>      export XDG_DATA_DIRS="${shared-mime-info}/share"
>    '';
>  
> +  enableParallelBuilding = false;
> +
>    dontUseCmakeConfigure = true;

`passthru.updateScript = gitUpdater { rev-prefix = "v"; };`
