From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sphinx immaterial theme at version 0.11.11
Date: Sat, 03 Aug 2024 12:38:29 +0000
Message-ID: <319350.rc1702745645@nixpkgs.nixlore.dev>
In-Reply-To: <319350@nixpkgs.nixlore.dev>
References: <319350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319350#discussion_r1702745645
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-immaterial/default.nix b/pkgs/development/python-modules/sphinx-immaterial/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  version = "0.11.11";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "jbms";
> +    repo = "sphinx-immaterial";
> +    rev = "v${version}";
> +    sha256 = "sha256-Wcc3Bkp9i3L9gxNVZO/+8rvAGzH6I+XRO8kzbVYbT4k=";

```suggestion
    hash = "sha256-Wcc3Bkp9i3L9gxNVZO/+8rvAGzH6I+XRO8kzbVYbT4k=";
```
