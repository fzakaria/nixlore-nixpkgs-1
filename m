From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 08 Jul 2024 14:44:59 +0000
Message-ID: <325541.rc1668782070@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1668773130@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1668773130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1668782070
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-timezone-field/default.nix b/pkgs/development/python-modules/django-timezone-field/default.nix
> @@ -14,26 +14,25 @@
> [...]
>    propagatedBuildInputs = [
>      django
>      djangorestframework
>      pytz
>    ];
>  
> -  pythonImportsCheck = [ "timezone_field" ];
> +  # pythonImportsCheck = [ "timezone_field" ];

For some reason, the checks still run when `pythonImportsCheck` is set, even though `doCheck = false`? Do you have an idea how to circumvent this?
