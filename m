From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karma-runner: 6.4.2 -> 6.4.4
Date: Tue, 29 Apr 2025 00:01:55 +0000
Message-ID: <399624.rc2065074277@nixpkgs.nixlore.dev>
In-Reply-To: <399624.patch.ac30d44b2c78@nixpkgs.nixlore.dev>
References: <399624@nixpkgs.nixlore.dev> <399624.patch.ac30d44b2c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399624#discussion_r2065074277
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karma-runner/package.nix b/pkgs/by-name/ka/karma-runner/package.nix
> @@ -2,27 +2,29 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-v6IiLz65NS8GwM/FPqRxR5qcFDDu7EqloR0SIensdDI=";
> +    tag = "v${version}";
> +    hash = "sha256-RfEmzUMzgOY6YG0MBheCgwmwOU3C5G8hybH40gLmsr4=";
>    };
>  
> -  patches = [
> -    ./fix-package-lock.patch

Can you also delete the patch file too.
