From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Thu, 18 Jul 2024 19:38:12 +0000
Message-ID: <328247.rc1683384249@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1683384249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -30,24 +30,19 @@ let
> [...]
>    pname = "triton";
> -  version = "2.1.0";
> +  version = "3.0.0";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "openai";
>      repo = pname;

```suggestion
    owner = "triton-lang";
    repo = "triton";
```
