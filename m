From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Fri, 19 Apr 2024 09:55:07 +0000
Message-ID: <286125.rc1572128607@nixpkgs.nixlore.dev>
In-Reply-To: <286125.rc1572020002@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.rc1572020002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1572128607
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

basically it's about usage of pname ,when it's not really linked.

eg in `repo = pname,` if someone forks a packages and keeps name
