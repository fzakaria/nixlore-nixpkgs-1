From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-ninja: 1.3.0 -> 1.3.0-unstable-2024-11-13
Date: Sun, 17 Nov 2024 17:46:52 +0000
Message-ID: <356206.rc1845548008@nixpkgs.nixlore.dev>
In-Reply-To: <356206.patch.6be7fb37a63d@nixpkgs.nixlore.dev>
References: <356206@nixpkgs.nixlore.dev> <356206.patch.6be7fb37a63d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356206#discussion_r1845548008
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ninja/default.nix b/pkgs/development/python-modules/django-ninja/default.nix
> @@ -14,16 +14,16 @@
>  
>  buildPythonPackage rec {
>    pname = "django-ninja";
> -  version = "1.3.0";
> +  version = "1.3.0-unstable-20241103";

```suggestion
  version = "1.3.0-unstable-2024-11-13";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
