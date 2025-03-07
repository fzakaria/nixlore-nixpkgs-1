From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.karney: init at 1.0.10
Date: Fri, 07 Mar 2025 23:45:00 +0000
Message-ID: <385993.rc1985851677@nixpkgs.nixlore.dev>
In-Reply-To: <385993.patch.3ff60d72fd35@nixpkgs.nixlore.dev>
References: <385993@nixpkgs.nixlore.dev> <385993.patch.3ff60d72fd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385993#discussion_r1985851677
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/karney/default.nix b/pkgs/development/python-modules/karney/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "karney";
> +  version = "1.0.10";
> +  pyproject = true;
> +
> +  doCheck = true;
> +
> +  src = fetchFromGitHub {
> +    inherit version;

```suggestion

```
not necessary=
