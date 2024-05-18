From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pygments: 2.17.2 -> 2.18.0, add sigmanificient to maintainers
Date: Sat, 18 May 2024 10:36:12 +0000
Message-ID: <311223.rc1605750673@nixpkgs.nixlore.dev>
In-Reply-To: <311223.patch.c7153cc3501b@nixpkgs.nixlore.dev>
References: <311223@nixpkgs.nixlore.dev> <311223.patch.c7153cc3501b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311223#discussion_r1605750673
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
> @@ -8,17 +8,18 @@
> [...]
>  
>      src = fetchPypi {
>        inherit pname version;
> -      hash = "sha256-2kbOyf0t5b46inhPQ05MSrZwtP9U1gXEwnF+nUnEw2c=";
> +      hash = "sha256-eG/4AvMukTEb/ziJ9umoboFQX+mfJzW7bWCuDFAE8Zk=";
>      };
>  
>      nativeBuildInputs = [

```suggestion
    build-system = [
```
