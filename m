From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogedns: 0.2.6 -> 0.2.8
Date: Thu, 31 Oct 2024 14:12:34 +0000
Message-ID: <340101.rc1824549316@nixpkgs.nixlore.dev>
In-Reply-To: <340101.patch.daa8c5b1d39c@nixpkgs.nixlore.dev>
References: <340101@nixpkgs.nixlore.dev> <340101.patch.daa8c5b1d39c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340101#discussion_r1824549316
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dogedns/package.nix b/pkgs/by-name/do/dogedns/package.nix
> @@ -39,7 +39,7 @@ rustPlatform.buildRustPackage rec {
>    '';
>  
>    meta = with lib; {
> -    description = "Reviving A command-line DNS client";
> +    description = "Reviving a command-line DNS client";
>      homepage = "https://github.com/Dj-Codeman/doge";
>      license = licenses.eupl12;

```suggestion
    license = lib.licenses.eupl12;
```
