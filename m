From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sat, 04 Jan 2025 06:49:29 +0000
Message-ID: <369259.rc1902594201@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1902238426@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1902238426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1902594201
X-GitHub-Login: diniamo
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

Not in the scope of those PR. Changing basic builders probably also has a convoluted process so I don't think I will bother.
