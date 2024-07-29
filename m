From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.py-ccm15: init at 0.0.9
Date: Mon, 29 Jul 2024 21:32:25 +0000
Message-ID: <330936.rc1695990982@nixpkgs.nixlore.dev>
In-Reply-To: <330936.patch.a16ce1577e35@nixpkgs.nixlore.dev>
References: <330936@nixpkgs.nixlore.dev> <330936.patch.a16ce1577e35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330936#discussion_r1695990982
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-ccm15/default.nix b/pkgs/development/python-modules/py-ccm15/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "py-ccm15";
> +  version = "0.0.9";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ocalvo";
> +    repo = "py-ccm15";
> +    # Upstream does not have a tag for this release and this is the exact release commit

File an issue, please.
