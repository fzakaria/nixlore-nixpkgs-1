From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcard: 0.16.1 -> 1.0.0
Date: Fri, 11 Apr 2025 13:28:33 +0000
Message-ID: <397614.rc2039568022@nixpkgs.nixlore.dev>
In-Reply-To: <397614.patch.eafc0af8b7fc@nixpkgs.nixlore.dev>
References: <397614@nixpkgs.nixlore.dev> <397614.patch.eafc0af8b7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397614#discussion_r2039568022
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vcard/default.nix b/pkgs/development/python-modules/vcard/default.nix
> @@ -11,20 +11,18 @@
>  
>  buildPythonPackage rec {
>    pname = "vcard";
> -  version = "0.16.1";
> +  version = "1.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8" || pythonAtLeast "3.13";

```suggestion
  disabled = pythonOlder "3.8";
```
Upstream supports 3.13 https://gitlab.com/engmark/vcard/-/commit/665f3e083aa26beb0d6080555e5d4c31b65f79c1
