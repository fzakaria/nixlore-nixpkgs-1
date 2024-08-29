From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 29 Aug 2024 16:55:27 +0000
Message-ID: <333225.rc1736718910@nixpkgs.nixlore.dev>
In-Reply-To: <333225.patch.59b9f8f6a5d4@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.patch.59b9f8f6a5d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1736718910
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-smtpd/default.nix b/pkgs/development/python-modules/pytest-smtpd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  disabled = pythonOlder "3.8";
> +
> +  # Pypi tarball doesn't include tests/
> +  src = fetchFromGitHub {
> +    owner = "bebleo";
> +    repo = "pytest-smtpd";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
