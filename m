From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylette: init at 4.0.0
Date: Sun, 19 Jan 2025 15:15:20 +0000
Message-ID: <373544.rc1921576598@nixpkgs.nixlore.dev>
In-Reply-To: <373544.rc1921535229@nixpkgs.nixlore.dev>
References: <373544@nixpkgs.nixlore.dev> <373544.rc1921535229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373544#discussion_r1921576598
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylette/default.nix b/pkgs/development/python-modules/pylette/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +        inherit version;
> +        pname = "pillow";
> +        hash = "sha256-Fmwc1NJDCbMNYfefSpEUt7IxPXRQkSJ3hV/139fNSgY=";
> +      };
> +    }))
> +    requests
> +    typer
> +    numpy_1

Yeah, that's a bummer... I fixed it. It seems like with a simple `substituteInPlace` on problematic packages solved this. I've tested the bin & the lib, everything seems fine now.
