From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-json-widget: init at 2.0.1
Date: Mon, 28 Oct 2024 09:42:41 +0000
Message-ID: <351419.rc1818724048@nixpkgs.nixlore.dev>
In-Reply-To: <351419.rc1818125199@nixpkgs.nixlore.dev>
References: <351419@nixpkgs.nixlore.dev> <351419.rc1818125199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351419#discussion_r1818724048
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-json-widget/default.nix b/pkgs/development/python-modules/django-json-widget/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  pythonImportCheck = [ "django_json_widget" ];
> +
> +  meta = {
> +    description = "Alternative widget that makes it easy to edit the jsonfield field of django";
> +    homepage = "https://github.com/jmrivas86/django-json-widget";
> +    changelog = "https://github.com/jmrivas86/django-json-widget/blob/v${version}/CHANGELOG.rst";
> +    license = lib.licenses.mit;

Added a note and a reference to upstream issue https://github.com/jmrivas86/django-json-widget/issues/93

Thanks for pointing that out!
