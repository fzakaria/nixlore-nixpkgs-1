From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ultralytics: init at 8.3.85
Date: Sat, 08 Mar 2025 17:02:03 +0000
Message-ID: <388227.rc1986117428@nixpkgs.nixlore.dev>
In-Reply-To: <388227.rc1986110047@nixpkgs.nixlore.dev>
References: <388227@nixpkgs.nixlore.dev> <388227.rc1986110047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388227#discussion_r1986117428
X-GitHub-Login: osbm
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

fixed
