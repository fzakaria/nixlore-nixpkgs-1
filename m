From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-include: 1.3.3 -> 1.4.0
Date: Tue, 27 Aug 2024 06:06:50 +0000
Message-ID: <337636.rc1732187955@nixpkgs.nixlore.dev>
In-Reply-To: <337636.patch.d97d05e1073a@nixpkgs.nixlore.dev>
References: <337636@nixpkgs.nixlore.dev> <337636.patch.d97d05e1073a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337636#discussion_r1732187955
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-include/default.nix b/pkgs/tools/misc/pandoc-include/default.nix
> @@ -10,14 +10,14 @@
> [...]
>      owner = "DCsunset";
>      repo = "pandoc-include";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-8eTK7jTwxgSjlxEzjFlL5mzt4tBolmS6fSRnbXDWYJc=";
> +    hash = "sha256-rhA+mPjwMoWwX0VIoSZ3aRmlgUy88eGyjSuM3BhyAAQ=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
