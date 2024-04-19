From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Fri, 19 Apr 2024 08:26:24 +0000
Message-ID: <286125.rc1572020002@nixpkgs.nixlore.dev>
In-Reply-To: <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1572020002
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "nanobind";
> +  version = "1.9.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "wjakob";
> +    repo = pname;

use of pname is considered an anti-pattern https://github.com/NixOS/nixpkgs/issues/277994
