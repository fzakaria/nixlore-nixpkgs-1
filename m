From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 02 May 2025 03:19:47 +0000
Message-ID: <329496.rc2071045412@nixpkgs.nixlore.dev>
In-Reply-To: <329496.r2811098293@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.r2811098293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2071045412
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lemurs.nix b/nixos/tests/lemurs.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ...
> +  }:
> +  {
> +    name = "lemurs";
> +    meta = with pkgs.lib.maintainers; {
> +      maintainers = [
> +        stunkymonkey
> +        nullcubee

Forgot to tell you my handle, sorry lol
```suggestion
        nullcube
```
