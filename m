From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.2.0 -> 2.4.0
Date: Fri, 20 Dec 2024 13:06:31 +0000
Message-ID: <366800.rc1893919432@nixpkgs.nixlore.dev>
In-Reply-To: <366800.patch.5266096a2ed8@nixpkgs.nixlore.dev>
References: <366800@nixpkgs.nixlore.dev> <366800.patch.5266096a2ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366800#discussion_r1893919432
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -27,14 +27,14 @@
> [...]
> -  version = "2.2.0";
> +  version = "2.4.0";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "wjakob";
>      repo = "nanobind";
>      rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
Could you please change `src.rev` by `src.tag` in `meta.changelog` ?
