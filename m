From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Sun, 12 Jan 2025 20:07:36 +0000
Message-ID: <372510.rc1912527386@nixpkgs.nixlore.dev>
In-Reply-To: <372510.patch.77d19d14b4a0@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.patch.77d19d14b4a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1912527386
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.0.11";
> +  pname = "spectra";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-jrNipRh8tjzuE80BGGeZwMeRo6077FeyeRMuElIXYrg=";
> +  };
> +  doCheck = false;

Please add a comment explaining why checks are disabled.
