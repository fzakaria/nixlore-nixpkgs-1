From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mobsf: init at 4.3.0
Date: Mon, 10 Mar 2025 12:17:57 +0000
Message-ID: <363017.rc1987171970@nixpkgs.nixlore.dev>
In-Reply-To: <363017.patch.5922530cf9fb@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev> <363017.patch.5922530cf9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017#discussion_r1987171970
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/http-tools/default.nix b/pkgs/development/python-modules/http-tools/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  mitmproxy,
> +  markupsafe,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "http-tools";
> +  version = "5.0.0";

```suggestion
  version = "5.0.0";
  pyproject = true;
```
May need to add `build-system = [ setuptools ];`
