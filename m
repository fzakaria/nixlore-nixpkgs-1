From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] norisk-client: init at 0.5.10
Date: Mon, 21 Oct 2024 12:57:04 +0000
Message-ID: <349304.rc1808762820@nixpkgs.nixlore.dev>
In-Reply-To: <349304@nixpkgs.nixlore.dev>
References: <349304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349304#discussion_r1808762820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  };
> +
> +  forceGitDeps = true;
> +
> +  makeCacheWritable = true;
> +
> +  cargoLock = {
> +    lockFile = "${src}/${cargoRoot}/Cargo.lock";

This triggers IFD, please copy the lockfile to nixpkgs.
