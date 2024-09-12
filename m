From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pw-viz:_0.2.0_=E2=86=92_0.3.0,_fix_build?=
Date: Thu, 12 Sep 2024 17:54:22 +0000
Message-ID: <340974.rc1757327967@nixpkgs.nixlore.dev>
In-Reply-To: <340974.patch.56a32a4fc913@nixpkgs.nixlore.dev>
References: <340974@nixpkgs.nixlore.dev> <340974.patch.56a32a4fc913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340974#discussion_r1757327967
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pw-viz/default.nix b/pkgs/applications/misc/pw-viz/default.nix
> @@ -14,13 +14,13 @@
> [...]
> +  version = "0.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "ax9d";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-lw4whdh8tNoS5XUlamQCq8f8z8K59uD90PSSo3skeyo=";
> +    sha256 = "sha256-fB7PnWWahCMKhGREg6neLmOZjh2OWLu61Vpmfsl03wA=";

```suggestion
    hash = "sha256-fB7PnWWahCMKhGREg6neLmOZjh2OWLu61Vpmfsl03wA=";
```
