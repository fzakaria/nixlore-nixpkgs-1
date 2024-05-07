From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Tue, 07 May 2024 11:42:33 +0000
Message-ID: <301260.rc1592335418@nixpkgs.nixlore.dev>
In-Reply-To: <301260.patch.185f7b4b15cc@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev> <301260.patch.185f7b4b15cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#discussion_r1592335418
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-scripts/package.nix b/pkgs/by-name/li/linux-scripts/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +, lz4
> +, lzop
> +, xz
> +, zstd
> +}:
> +
> +let
> +  extractVmLinuxDeps = [

Maybe a more generic name since there's no reason to have different paths for different scripts?  Could literally just be `path`.
