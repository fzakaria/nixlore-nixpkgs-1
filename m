From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fitparse: init at 1.2.0; garmin-grafana: init at 0.3.0
Date: Thu, 01 May 2025 16:44:57 +0000
Message-ID: <403107.rc2070498371@nixpkgs.nixlore.dev>
In-Reply-To: <403107.patch.60593ea7805e@nixpkgs.nixlore.dev>
References: <403107@nixpkgs.nixlore.dev> <403107.patch.60593ea7805e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403107#discussion_r2070498371
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fitparse/default.nix b/pkgs/development/python-modules/fitparse/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "fitparse";
> +  version = "1.2.0";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "fitparse";
> +    hash = "sha256-LWkQIkUt6m2rrRPMbgF8pGf+ijqJXNOsZ6UKe7cWtKk=";
> +  };

fetchFromGitHub is preferred nowadays unless there is a compelling reason to not use it.
