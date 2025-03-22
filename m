From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bump-my-version: init at 1.0.2
Date: Sat, 22 Mar 2025 10:10:54 +0000
Message-ID: <392040.rc2008739661@nixpkgs.nixlore.dev>
In-Reply-To: <392040.patch.f7878586fecc@nixpkgs.nixlore.dev>
References: <392040@nixpkgs.nixlore.dev> <392040.patch.f7878586fecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392040#discussion_r2008739661
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    longDescription = ''
> +      This is a maintained refactor of the bump2version fork of the
> +      excellent bumpversion project. This is a small command line tool to
> +      simplify releasing software by updating all version strings in your source code
> +      by the correct increment and optionally commit and tag the changes.
> +    '';
> +    homepage = "https://github.com/callowayproject/bump-my-version";
> +    changelog = "https://github.com/callowayproject/bump-my-version/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/callowayproject/bump-my-version/tag/${version}";
```
