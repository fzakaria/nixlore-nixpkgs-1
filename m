From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rtf-tokenize: init at 1.0.0
Date: Fri, 01 Nov 2024 15:05:00 +0000
Message-ID: <347510.rc1825929035@nixpkgs.nixlore.dev>
In-Reply-To: <347510.patch.bcc1c9a31427@nixpkgs.nixlore.dev>
References: <347510@nixpkgs.nixlore.dev> <347510.patch.bcc1c9a31427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347510#discussion_r1825929035
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtf-tokenize/default.nix b/pkgs/development/python-modules/rtf-tokenize/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  lib,
> +  fetchPypi,
> +  python3Packages,
> +  setuptools,
> +  pythonImportsCheckHook,
> +  pytestCheckHook,
> +}:
> +python3Packages.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
