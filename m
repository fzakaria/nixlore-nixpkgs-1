From: "pacaroha" <pacaroha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-lambda-build: init at 2.1.0
Date: Thu, 29 May 2025 23:01:19 +0000
Message-ID: <412192.rc2114867951@nixpkgs.nixlore.dev>
In-Reply-To: <412192.patch.789fca0fa034@nixpkgs.nixlore.dev>
References: <412192@nixpkgs.nixlore.dev> <412192.patch.789fca0fa034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412192#discussion_r2114867951
X-GitHub-Login: pacaroha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "poetry-plugin-lambda-build";
> +  version = "2.1.0";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "micmurawski";
> +    repo = pname;

I'm curious about this one. Why does this matter?
