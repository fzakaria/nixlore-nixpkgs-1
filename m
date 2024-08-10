From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] customtkinter: build from source
Date: Sat, 10 Aug 2024 21:22:38 +0000
Message-ID: <333720.rc1712738815@nixpkgs.nixlore.dev>
In-Reply-To: <333720.patch.c9490230ad2a@nixpkgs.nixlore.dev>
References: <333720@nixpkgs.nixlore.dev> <333720.patch.c9490230ad2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333720#discussion_r1712738815
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
> @@ -17,20 +18,24 @@ buildPythonPackage {
> [...]
> +  src = fetchFromGitHub {
> +    owner = "TomSchimansky";
> +    repo = "CustomTkinter";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-1g2wdXbUv5xNnpflFLXvU39s16kmwvuegKWd91E3qm4=";
>    };
>  
>    nativeBuildInputs = [

Now days we are using build-system for python build tools.

```suggestion
  build-system = [
```
