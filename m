From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.humann: init at 3.0.0
Date: Tue, 10 Sep 2024 17:20:01 +0000
Message-ID: <340539.rc1752367827@nixpkgs.nixlore.dev>
In-Reply-To: <340539.rc1751878099@nixpkgs.nixlore.dev>
References: <340539@nixpkgs.nixlore.dev> <340539.rc1751878099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340539#discussion_r1752367827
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

Is there any scenario in which `humann-db` will not be passed?
