From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fastexcel: init at 0.12.1
Date: Mon, 13 Jan 2025 14:42:41 +0000
Message-ID: <373419.rc1913302892@nixpkgs.nixlore.dev>
In-Reply-To: <373419.rc1913136656@nixpkgs.nixlore.dev>
References: <373419@nixpkgs.nixlore.dev> <373419.rc1913136656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373419#discussion_r1913302892
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastexcel/default.nix b/pkgs/development/python-modules/fastexcel/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = [
> +    "fastexcel"
> +  ];
> +
> +  # No tests present in the pypi archive
> +  doCheck = false;

I tried this first but was unable to build it from here (was complaining about missing `Cargo.toml` even though I set `buildAntTestSubdir = "python";`).
I fell back to pypi for this reason.
