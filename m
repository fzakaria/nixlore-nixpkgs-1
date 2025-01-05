From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] davinci-resolve and davinci-resolve-studio: fix panel support and add missing applications
Date: Sun, 05 Jan 2025 18:04:34 +0000
Message-ID: <370719.rc1903315978@nixpkgs.nixlore.dev>
In-Reply-To: <370719.rc1903283459@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev> <370719.rc1903283459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719#discussion_r1903315978
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
> @@ -14,6 +14,8 @@
>    buildFHSEnvChroot,
>    bash,
>    writeText,
> +  writeShellScriptBin,
> +  symlinkJoin,

changed to
symlinkJoin,
writeShellScriptBin,
writeText,
