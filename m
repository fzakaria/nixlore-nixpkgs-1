From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nireports: init at 23.2.1
Date: Wed, 03 Jul 2024 21:37:53 +0000
Message-ID: <317618.rc1664842785@nixpkgs.nixlore.dev>
In-Reply-To: <317618.patch.959c312ad07a@nixpkgs.nixlore.dev>
References: <317618@nixpkgs.nixlore.dev> <317618.patch.959c312ad07a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317618#discussion_r1664842785
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nireports/default.nix b/pkgs/development/python-modules/nireports/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "nipreps";
> +    repo = "nireports";
> +    rev = "refs/tags/${version}";

```suggestion
    rev = version;
```
