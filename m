From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Tue, 14 Jan 2025 22:15:59 +0000
Message-ID: <369259.rc1915672919@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1902238426@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1902238426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1915672919
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher/package.nix b/pkgs/by-name/um/umu-launcher/package.nix
> @@ -0,0 +1,16 @@
> +{ buildFHSEnv, umu-launcher-unwrapped }:
> +buildFHSEnv {
> +  # HACK: This has to be umu-run for the executable to be called that, but the
> +  # package attribute is still umu-launcher. Is there a better way?
> +  pname = "umu-run";

`executableName` is now merged
