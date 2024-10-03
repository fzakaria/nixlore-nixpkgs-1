From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 15:53:39 +0000
Message-ID: <345940.rc1786473135@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.36da7cfec47a@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.36da7cfec47a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786473135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pgactivity/default.nix b/pkgs/development/python-modules/django-pgactivity/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "django-pgactivity";
> +  version = "1.5.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Opus10";
> +    repo = pname;

```suggestion
    repo = "django-pgactivity";
```
