From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ultralytics: init at 8.3.85
Date: Sat, 08 Mar 2025 16:13:10 +0000
Message-ID: <388227.rc1986110047@nixpkgs.nixlore.dev>
In-Reply-To: <388227.patch.dce3fd5c4f9f@nixpkgs.nixlore.dev>
References: <388227@nixpkgs.nixlore.dev> <388227.patch.dce3fd5c4f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388227#discussion_r1986110047
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ultralytics";
> +  version = "8.3.85";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ultralytics";
> +    repo = pname;

use of pname like this is an antipattern as it breaks overrides
