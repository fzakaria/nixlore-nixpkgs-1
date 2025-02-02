From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Sun, 02 Feb 2025 15:45:25 +0000
Message-ID: <376129.rc1938521128@nixpkgs.nixlore.dev>
In-Reply-To: <376129@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938521128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix b/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix
> @@ -0,0 +1,59 @@
> [...]
> +  version = "2023.1.25";
> +
> +in
> +buildPythonPackage {
> +  inherit pname version;
> +  pyproject = true;
> +
> +  # The GitHub repo has no tag, so we fallback to PyPI instead

That's a shame. Maybe we can create an upstream issue?
