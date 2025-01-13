From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fastexcel: init at 0.12.1
Date: Mon, 13 Jan 2025 12:42:54 +0000
Message-ID: <373419.rc1913134939@nixpkgs.nixlore.dev>
In-Reply-To: <373419.patch.9bfe9c98e7cb@nixpkgs.nixlore.dev>
References: <373419@nixpkgs.nixlore.dev> <373419.patch.9bfe9c98e7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373419#discussion_r1913134939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastexcel/default.nix b/pkgs/development/python-modules/fastexcel/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "fastexcel"
> +  ];
> +
> +  # No tests present in the pypi archive
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A fast excel file reader for Python, written in Rust";

We stop the A prefix usually
