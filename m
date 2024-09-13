From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.humann: init at 3.0.0
Date: Fri, 13 Sep 2024 23:09:27 +0000
Message-ID: <340539.rc1759601531@nixpkgs.nixlore.dev>
In-Reply-To: <340539.rc1751878099@nixpkgs.nixlore.dev>
References: <340539@nixpkgs.nixlore.dev> <340539.rc1751878099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340539#discussion_r1759601531
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humann/default.nix b/pkgs/development/python-modules/humann/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  fetchzip,
> +  fetchFromGitHub,
> +  setuptools,
> +  biom-format,
> +  bowtie2,
> +  diamond,
> +  samtools,
> +  humann-db,

Checked with the Discord server, this should be unneccesary.
