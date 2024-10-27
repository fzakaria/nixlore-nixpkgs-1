From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-json-widget: init at 2.0.1
Date: Sun, 27 Oct 2024 15:31:59 +0000
Message-ID: <351419.rc1818125199@nixpkgs.nixlore.dev>
In-Reply-To: <351419.patch.bf95ef2b59c8@nixpkgs.nixlore.dev>
References: <351419@nixpkgs.nixlore.dev> <351419.patch.bf95ef2b59c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351419#discussion_r1818125199
X-GitHub-Login: mweinelt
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

Can you clarify the license with upstream?

https://github.com/jmrivas86/django-json-widget/blame/a111908cf2ce7410ba65e0d69bee442d6681e5a5/setup.py#L59
https://github.com/jmrivas86/django-json-widget/blame/a111908cf2ce7410ba65e0d69bee442d6681e5a5/setup.py#L69
https://github.com/jmrivas86/django-json-widget/blob/a111908cf2ce7410ba65e0d69bee442d6681e5a5/LICENSE#L2
