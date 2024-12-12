From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.django-q2: init at 1.7.4; mailmanPackages.hyperkitty: 1.3.9 -> 1.3.12; mailmanPackages: use python 3.12; python3Packages.django-q: drop
Date: Thu, 12 Dec 2024 17:18:42 +0000
Message-ID: <363754.rc1882576053@nixpkgs.nixlore.dev>
In-Reply-To: <363754.patch.1b8f54d2a16c@nixpkgs.nixlore.dev>
References: <363754@nixpkgs.nixlore.dev> <363754.patch.1b8f54d2a16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363754#discussion_r1882576053
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/hyperkitty.nix b/pkgs/servers/mail/mailman/hyperkitty.nix
> @@ -7,15 +7,15 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://gitlab.com/mailman/hyperkitty/-/releases/${version}/downloads/hyperkitty-${version}.tar.gz";
> -    hash = "sha256-BfhCh4zZcfwoIfubW/+MUWXwh1yFOH/jpRdQdsj6lME=";
> +    hash = "sha256-3rWCk37FvJ6pwdXYa/t2pNpCm2Dh/qb9aWTnxmfPFh0=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
