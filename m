From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.metaphlan: init at 4.1.0
Date: Mon, 09 Dec 2024 14:08:54 +0000
Message-ID: <311463.rc1876040883@nixpkgs.nixlore.dev>
In-Reply-To: <311463.patch.ec84ccec8bb0@nixpkgs.nixlore.dev>
References: <311463@nixpkgs.nixlore.dev> <311463.patch.ec84ccec8bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311463#discussion_r1876040883
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phylophlan/default.nix b/pkgs/development/python-modules/phylophlan/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  pyproject = true;
> +  build-system = [ setuptools ];
> +
> +  src = fetchFromGitHub {
> +    owner = "biobakery";
> +    repo = "phylophlan";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = version;
```
