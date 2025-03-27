From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyssim: 0.6 -> 0.7
Date: Thu, 27 Mar 2025 21:47:40 +0000
Message-ID: <383992.rc2017642021@nixpkgs.nixlore.dev>
In-Reply-To: <383992.patch.51dd6751364f@nixpkgs.nixlore.dev>
References: <383992@nixpkgs.nixlore.dev> <383992.patch.51dd6751364f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383992#discussion_r2017642021
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyssim/default.nix b/pkgs/development/python-modules/pyssim/default.nix
> @@ -5,41 +5,39 @@
> [...]
>      pillow
> +    pywavelets
>    ];
>  
>    # PyPI tarball doesn't contain test images so let's use GitHub
>    src = fetchFromGitHub {
>      owner = "jterrace";
>      repo = pname;

```suggestion
    repo = "pyssim";
    tag = "v${version}";
    hash = "sha256-LDNIugQeRqNsAZ5ZxS/NxHokEAwefpfRutTRpR0IcXk=";
```
Not blocking but encouraged
