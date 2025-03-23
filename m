From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sciform: init at 0.39.0
Date: Sun, 23 Mar 2025 01:36:25 +0000
Message-ID: <392157.rc2008988708@nixpkgs.nixlore.dev>
In-Reply-To: <392157.patch.4d4a78b9960c@nixpkgs.nixlore.dev>
References: <392157@nixpkgs.nixlore.dev> <392157.patch.4d4a78b9960c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392157#discussion_r2008988708
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sciform/default.nix b/pkgs/development/python-modules/sciform/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pythonImportsCheck = [
> +    "sciform"
> +  ];
> +
> +  meta = {
> +    description = "A package for formatting numbers into scientific formatted strings";
> +    homepage = "https://sciform.readthedocs.io/en/stable/";
> +    changelog = "https://github.com/jagerber48/sciform/blob/${src.rev}/CHANGELOG.rst";

```suggestion
    changelog = "https://github.com/jagerber48/sciform/blob/${src.tag}/CHANGELOG.rst";
```
