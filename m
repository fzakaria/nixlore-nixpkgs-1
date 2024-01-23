From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Tue, 23 Jan 2024 12:28:58 +0000
Message-ID: <279879.rc1463213166@nixpkgs.nixlore.dev>
In-Reply-To: <279879.patch.99b9a12a1561@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev> <279879.patch.99b9a12a1561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#discussion_r1463213166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/netexec/default.nix b/pkgs/tools/security/netexec/default.nix
> @@ -1,172 +1,105 @@
> [...]
> -    description = "Network service exploitation tool (Maintaned fork of CrackMapExec)";
> +    description = "Network service exploitation tool (maintained fork of CrackMapExec)";
>      homepage = "https://github.com/Pennyw0rth/NetExec";
>      changelog = "https://github.com/Pennyw0rth/NetExec/releases/tag/v${version}";
>      license = with licenses; [ bsd2 ];
>      mainProgram = "nxc";
>      maintainers = with maintainers; [ vncsb ];
> +    broken = stdenv.isDarwin;

We should add a short comment with the reason
