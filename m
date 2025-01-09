From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ohmepy: init at 1.2.3
Date: Thu, 09 Jan 2025 12:14:30 +0000
Message-ID: <369709.rc1908684981@nixpkgs.nixlore.dev>
In-Reply-To: <369709.patch.3b2c5ddf974e@nixpkgs.nixlore.dev>
References: <369709@nixpkgs.nixlore.dev> <369709.patch.3b2c5ddf974e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369709#discussion_r1908684981
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ohmepy/default.nix b/pkgs/development/python-modules/ohmepy/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "dan-r";
> +    repo = "ohmepy";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
