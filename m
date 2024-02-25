From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionshare: 2.6 -> 2.6.1
Date: Sun, 25 Feb 2024 02:03:19 +0000
Message-ID: <291236.rc1501727993@nixpkgs.nixlore.dev>
In-Reply-To: <291236.patch.4d6ea7fc8a37@nixpkgs.nixlore.dev>
References: <291236@nixpkgs.nixlore.dev> <291236.patch.4d6ea7fc8a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291236#discussion_r1501727993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
> @@ -91,6 +95,9 @@ rec {
>        pynacl
>        requests
>        unidecode
> +      waitress
> +      python3Packages.qrcode
> +      python3Packages.pyside6

```suggestion
      pynacl
      pyside6
      qrcode
      requests
      unidecode
      waitress
```
