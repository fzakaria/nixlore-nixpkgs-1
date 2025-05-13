From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jinja2-git-dir: init at 0.5.0
Date: Tue, 13 May 2025 14:22:55 +0000
Message-ID: <406748.rc2086958018@nixpkgs.nixlore.dev>
In-Reply-To: <406748.patch.cf80a2030657@nixpkgs.nixlore.dev>
References: <406748@nixpkgs.nixlore.dev> <406748.patch.cf80a2030657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406748#discussion_r2086958018
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-git-dir/default.nix b/pkgs/development/python-modules/jinja2-git-dir/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "gordon-code";
> +    repo = "jinja2-git-dir";
> +    tag = version;

```suggestion
    tag = "v${version}";
```
