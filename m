From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgkit: init at 1.2.3
Date: Tue, 29 Oct 2024 22:18:28 +0000
Message-ID: <300145.rc1821597947@nixpkgs.nixlore.dev>
In-Reply-To: <300145.patch.39c135b14551@nixpkgs.nixlore.dev>
References: <300145@nixpkgs.nixlore.dev> <300145.patch.39c135b14551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300145#discussion_r1821597947
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgkit/default.nix b/pkgs/development/python-modules/imgkit/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, python3Packages, fetchPypi, six}:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "imgkit";
> +  version = "1.2.3";
> +

```suggestion
  pyproject = true;

```
