From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.certbot: 2.7.4 -> 2.9.0
Date: Sat, 10 Feb 2024 08:08:17 +0000
Message-ID: <287613.rc1485009515@nixpkgs.nixlore.dev>
In-Reply-To: <287613.patch.cf82d52a23cd@nixpkgs.nixlore.dev>
References: <287613@nixpkgs.nixlore.dev> <287613.patch.cf82d52a23cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287613#discussion_r1485009515
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
> @@ -92,9 +89,11 @@ buildPythonPackage rec {
>      '';
>  
>    meta = with lib; {
> -    homepage = src.meta.homepage;
> +    homepage = "https://github.com/certbot/certbot";
> +    changelog = "https://github.com/certbot/certbot/blob/v2.9.0/certbot/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/certbot/certbot/blob/v${version}/certbot/CHANGELOG.md";
```
