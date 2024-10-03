From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 15:51:59 +0000
Message-ID: <345940.rc1786470877@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.482a30b4527d@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.482a30b4527d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786470877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tenant-schemas-celery/default.nix b/pkgs/development/python-modules/tenant-schemas-celery/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "tenant-schemas-celery";
> +  version = "3.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "maciej-gol";
> +    repo = pname;

```suggestion
    repo = "tenant-schemas-celery";
```
