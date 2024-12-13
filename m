From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-menu: 0.4.3 -> 0.4.5
Date: Fri, 13 Dec 2024 19:39:30 +0000
Message-ID: <362553.rc1884421740@nixpkgs.nixlore.dev>
In-Reply-To: <362553.patch.23aca92fa2d4@nixpkgs.nixlore.dev>
References: <362553@nixpkgs.nixlore.dev> <362553.patch.23aca92fa2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362553#discussion_r1884421740
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bitwarden-menu/default.nix b/pkgs/applications/misc/bitwarden-menu/default.nix
> @@ -8,13 +8,13 @@
> [...]
>    src = fetchPypi {
>      pname = "bitwarden_menu";
>      inherit version;
> -    hash = "sha256-tuIolWvQ/vKSJr6oUTL7ZLPgdkYsIZods5yQNNfWbWY=";
> +    hash = "sha256-vUlNqSVdGhfN5WjDjf1ub32Y2WoBndIdFzfCNwo5+Vg=";
>    };
>  
>    nativeBuildInputs = with python3Packages; [

```suggestion
  build-system = with python3Packages; [
```
