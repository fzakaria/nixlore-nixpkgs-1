From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskreen: init at 2.0.4
Date: Fri, 19 Jan 2024 18:42:58 +0000
Message-ID: <282044.rc1459537332@nixpkgs.nixlore.dev>
In-Reply-To: <282044.patch.790bdc27c7b9@nixpkgs.nixlore.dev>
References: <282044@nixpkgs.nixlore.dev> <282044.patch.790bdc27c7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282044#discussion_r1459537332
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskreen/package.nix b/pkgs/by-name/de/deskreen/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  deskreen = appimageTools.wrapType2{
> +    name = pname;
> +    src = fetchurl {
> +      url = "https://github.com/pavlobu/deskreen/releases/download/v${version}/Deskreen-${version}.AppImage";
> +      sha256 = "sha256-0jI/mbXaXanY6ay2zn+dPWGvsqWRcF8aYHRvfGVsObE=";
> +    };
> +    extraPkgs = pkgs: with pkgs;[

```suggestion
    extraPkgs = pkgs: with pkgs; [
```
