From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.9.2 -> 5.10
Date: Sun, 16 Feb 2025 12:02:00 +0000
Message-ID: <382341.rc1957309473@nixpkgs.nixlore.dev>
In-Reply-To: <382341.patch.85901fb63822@nixpkgs.nixlore.dev>
References: <382341@nixpkgs.nixlore.dev> <382341.patch.85901fb63822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382341#discussion_r1957309473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-otp/default.nix b/pkgs/development/python-modules/django-otp/default.nix
> @@ -12,14 +12,14 @@
> [...]
> -  version = "1.5.2";
> +  version = "1.5.4";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "django-otp";
>      repo = "django-otp";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
we could update that
