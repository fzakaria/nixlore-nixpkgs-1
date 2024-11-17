From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfv: init at 3.1.0
Date: Sun, 17 Nov 2024 22:14:40 +0000
Message-ID: <356778.rc1845672780@nixpkgs.nixlore.dev>
In-Reply-To: <356778.r2441245077@nixpkgs.nixlore.dev>
References: <356778@nixpkgs.nixlore.dev> <356778.r2441245077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356778#discussion_r1845672780
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfv/default.nix b/pkgs/development/python-modules/cfv/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "cfv";
> +  version = "3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "cfv-project";
> +    repo = "cfv";
> +    rev = "v${version}";

`refs/tags/v${version}` would be safer in case there is ever a branch matching the tag name
