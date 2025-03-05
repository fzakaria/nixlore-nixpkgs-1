From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 2.0.1 -> 2.1.1
Date: Wed, 05 Mar 2025 19:18:45 +0000
Message-ID: <387217.rc1982056469@nixpkgs.nixlore.dev>
In-Reply-To: <387217.patch.166585287555@nixpkgs.nixlore.dev>
References: <387217@nixpkgs.nixlore.dev> <387217.patch.166585287555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387217#discussion_r1982056469
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
> @@ -45,14 +47,14 @@ buildPythonPackage rec {
> [...]
>    };
>  
>    patches = [
>      # https://github.com/python-poetry/poetry/pull/9939
>      (fetchpatch2 {
> -      url = "https://github.com/python-poetry/poetry/commit/89c0d02761229a8aa7ac5afcbc8935387bde4c5b.patch?full_index=1";
> -      hash = "sha256-YuAevkmCSTGuFPfuKrJfcLUye1YGpnHSb9TFSW7F1SU=";
> +      url = "https://github.com/python-poetry/poetry/pull/9939/commits/c2387ff3c878ab608d7616e4984fc01c4226416c.patch?full_index=1";

```suggestion
      url = "https://github.com/python-poetry/poetry/commit/c2387ff3c878ab608d7616e4984fc01c4226416c.patch?full_index=1";
```
Otherwise the URL will result in a 404 if I force push the PR's branch.
