From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.decora-wifi: init at 1.4
Date: Tue, 01 Apr 2025 08:21:27 +0000
Message-ID: <394560.rc2022384926@nixpkgs.nixlore.dev>
In-Reply-To: <394560.rc2020196713@nixpkgs.nixlore.dev>
References: <394560@nixpkgs.nixlore.dev> <394560.rc2020196713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394560#discussion_r2022384926
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/decora-wifi/default.nix b/pkgs/development/python-modules/decora-wifi/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    pname = "decora-wifi";
> +    inherit version;
> +    hash = "sha256-BIQssxEpwCIyj5z0N2ev9cJr/y907g0Lb7h5iD9dApM=";
> +  };
> +
> +  dependencies = [ requests ];
> +

You are right, but I personally prefer when they are explicitly disabled.
It removes the doubt of "has the packager forgotten to run them?".
