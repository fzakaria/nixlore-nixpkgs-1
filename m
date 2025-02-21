From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-myst: init at 0.2.1
Date: Fri, 21 Feb 2025 19:49:46 +0000
Message-ID: <329919.rc1966091308@nixpkgs.nixlore.dev>
In-Reply-To: <329919.patch.cfecd1554d10@nixpkgs.nixlore.dev>
References: <329919@nixpkgs.nixlore.dev> <329919.patch.cfecd1554d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329919#discussion_r1966091308
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-myst/default.nix b/pkgs/development/python-modules/mdformat-myst/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "mdformat-myst";
> +  version = "0.2.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "executablebooks";
> +    repo = "mdformat-myst";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
