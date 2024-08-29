From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weblate: 5.6.2 -> 5.7
Date: Thu, 29 Aug 2024 01:59:43 +0000
Message-ID: <334849.rc1735471635@nixpkgs.nixlore.dev>
In-Reply-To: <334849.patch.04f5adbade2f@nixpkgs.nixlore.dev>
References: <334849@nixpkgs.nixlore.dev> <334849.patch.04f5adbade2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334849#discussion_r1735471635
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-otp-webauthn/default.nix b/pkgs/development/python-modules/django-otp-webauthn/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # Tests are on the roadmap, but not yet implemented
> +
> +  pythonImportsCheck = [ "django_otp_webauthn" ];
> +
> +  meta = with lib; {
> +    description = "Passkey support for Django";
> +    homepage = "https://github.com/Stormbase/django-otp-webauthn";
> +    changelog = "https://github.com/Stormbase/django-otp-webauthn/blob/main/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/Stormbase/django-otp-webauthn/blob/v${version}/CHANGELOG.md";
```
