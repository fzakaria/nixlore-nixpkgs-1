From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-contract: init at 2.3.2
Date: Sat, 15 Mar 2025 13:40:56 +0000
Message-ID: <390087.c2726563892@nixpkgs.nixlore.dev>
In-Reply-To: <390087@nixpkgs.nixlore.dev>
References: <390087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390087#issuecomment-2726563892
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests cannot be run, due to missing django project (netbox instance)
> ==================================== ERRORS ====================================
> _____________ ERROR collecting netbox_contract/tests/test_views.py _____________
> netbox_contract/tests/test_views.py:4: in <module>
>     from django.contrib.contenttypes.models import ContentType
> /nix/store/8f1vz4842azcfrap704i7qmjl6qflyk7-python3.12-django-5.1.7/lib/python3.12/site-packages/django/contrib/contenttypes/models.py:134: in <module>
>     class ContentType(models.Model):
> /nix/store/8f1vz4842azcfrap704i7qmjl6qflyk7-python3.12-django-5.1.7/lib/python3.12/site-packages/django/db/models/base.py:129: in __new__
>     app_config = apps.get_containing_app_config(module)
> /nix/store/8f1vz4842azcfrap704i7qmjl6qflyk7-python3.12-django-5.1.7/lib/python3.12/site-packages/django/apps/registry.py:260: in get_containing_app_config
>     self.check_apps_ready()
> /nix/store/8f1vz4842azcfrap704i7qmjl6qflyk7-python3.12-django-5.1.7/lib/python3.12/site-packages/django/apps/registry.py:137: in check_apps_ready
>     settings.INSTALLED_APPS
> /nix/store/8f1vz4842azcfrap704i7qmjl6qflyk7-python3.12-django-5.1.7/lib/python3.12/site-packages/django/conf/__init__.py:81: in __getattr__
>     self._setup(name)
> /nix/store/8f1vz4842azcfrap704i7qmjl6qflyk7-python3.12-django-5.1.7/lib/python3.12/site-packages/django/conf/__init__.py:61: in _setup
>     raise ImproperlyConfigured(
> E   django.core.exceptions.ImproperlyConfigured: Requested setting INSTALLED_APPS, but settings are not configured. You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
> =========================== short test summary info ============================
> ERROR netbox_contract/tests/test_views.py - django.core.exceptions.ImproperlyConfigured: Requested setting INSTALLED_AP...
> !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
