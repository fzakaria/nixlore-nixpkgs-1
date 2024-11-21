From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stable-baselines3: init at 2.3.2
Date: Thu, 21 Nov 2024 17:24:37 +0000
Message-ID: <355954.rc1852568866@nixpkgs.nixlore.dev>
In-Reply-To: <355954.patch.af48b9b14a9e@nixpkgs.nixlore.dev>
References: <355954@nixpkgs.nixlore.dev> <355954.patch.af48b9b14a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355954#discussion_r1852568866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "DLR-RM";
> +    repo = "stable-baselines3";
> +    # commit with updated dependencies since gymnasium is not compatible with the latest release:

Then we should really adjust version to contain a -unstable-XXXX-XX-XX (please fill in the date of the commit)
