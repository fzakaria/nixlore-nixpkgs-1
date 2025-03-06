From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Thu, 06 Mar 2025 18:47:06 +0000
Message-ID: <371906.rc1983887716@nixpkgs.nixlore.dev>
In-Reply-To: <371906.rc1983834116@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.rc1983834116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1983887716
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    dontConfigure = true;
> +    dontCheckForBrokenSymlinks = true;
> +    dontInstall = false;
> +    dontFixup = true;
> +    outputHashMode = "recursive";
> +    doCheck = false;
> +    outputHashAlgo = "sha256";
> +    outputHash =

yeah, I added the bypass the broken symlink check after it was added, firstly I thought the problem was on my end and wanted to keep investigating that, but then I realized that it was left by wepack-cli and forgot to remove it, my bad completely
