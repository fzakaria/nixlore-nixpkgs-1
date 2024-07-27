From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.16.5 -> 0.17.0
Date: Sat, 27 Jul 2024 13:31:55 +0000
Message-ID: <330313.rc1693958250@nixpkgs.nixlore.dev>
In-Reply-To: <330313.patch.44c84dc78330@nixpkgs.nixlore.dev>
References: <330313@nixpkgs.nixlore.dev> <330313.patch.44c84dc78330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330313#discussion_r1693958250
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
> @@ -1,27 +1,27 @@
> [...]
>  
> -  vendorHash = "sha256-VZTX0LPZkqN4+OaaIkwepbGwPtud8Cu7Uq7t1bAUC8M=";
> +  vendorHash = "sha256-tU2msDHktlU0SvvxLQCU64p8DpL8B0QiliVCuHlLTHQ=";
>  
>    subPackages = [ "cmd/restic" ];
>  
> -  nativeBuildInputs = [ installShellFiles makeWrapper ];
> +  nativeBuildInputs = [ installShellFiles makeWrapper python3 ];

`python3` should be `nativeCheckInputs`.

Unrelated: they really should have used shell.
