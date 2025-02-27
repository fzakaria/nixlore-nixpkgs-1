From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pydantic-ai: init 0.0.27
Date: Thu, 27 Feb 2025 23:59:13 +0000
Message-ID: <385468.rc1974514388@nixpkgs.nixlore.dev>
In-Reply-To: <385468.patch.675ebaecd283@nixpkgs.nixlore.dev>
References: <385468@nixpkgs.nixlore.dev> <385468.patch.675ebaecd283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385468#discussion_r1974514388
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "pydantic";
> +    repo = "pydantic-ai";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
