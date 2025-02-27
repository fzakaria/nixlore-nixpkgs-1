From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pydantic-ai: init 0.0.27
Date: Thu, 27 Feb 2025 23:59:03 +0000
Message-ID: <385468.rc1974514281@nixpkgs.nixlore.dev>
In-Reply-To: <385468.patch.1a9410d116f5@nixpkgs.nixlore.dev>
References: <385468@nixpkgs.nixlore.dev> <385468.patch.1a9410d116f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385468#discussion_r1974514281
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logfire-api/default.nix b/pkgs/development/python-modules/logfire-api/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    pname = "logfire_api";
> +    inherit version;
> +    hash = "sha256-sqOJHBES/xUbzJJ0VD0romqKMNQL2Uwa0+sV+59KPwg=";

fetchFromGitHub is preferred
