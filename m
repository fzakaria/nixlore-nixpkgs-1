From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: fix undefined reference in version script with llvm bintools
Date: Sat, 25 Jan 2025 15:50:14 +0000
Message-ID: <374721.rc1929566457@nixpkgs.nixlore.dev>
In-Reply-To: <374721.rc1929566085@nixpkgs.nixlore.dev>
References: <374721@nixpkgs.nixlore.dev> <374721.rc1929566085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374721#discussion_r1929566457
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtirpc/package.nix b/pkgs/by-name/li/libtirpc/package.nix
> @@ -6,58 +6,66 @@
> [...]
> +    meta = with lib; {
> +      homepage = "https://sourceforge.net/projects/libtirpc/";
> +      description = "Transport-independent Sun RPC implementation (TI-RPC)";
> +      license = licenses.bsd3;
> +      platforms = platforms.linux;
> +      maintainers = with maintainers; [ abbradar ];
> +      longDescription = ''
> +        Currently, NFS commands use the SunRPC routines provided by the

🤷‍♂️ existed before this PR.
