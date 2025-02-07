From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.1.12
Date: Fri, 07 Feb 2025 10:50:24 +0000
Message-ID: <357554.rc1946340506@nixpkgs.nixlore.dev>
In-Reply-To: <357554.patch.eb81f677c796@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev> <357554.patch.eb81f677c796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554#discussion_r1946340506
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mawk/default.nix b/pkgs/development/python-modules/mawk/default.nix
> @@ -0,0 +1,24 @@
> +{ python3Packages, lib }:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
Do not use python3Packages when defining Python modules. Add `buildPythonPackage` etc. to the argument list above
