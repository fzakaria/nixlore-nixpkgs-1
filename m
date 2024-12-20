From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfv: init at 3.1.0
Date: Fri, 20 Dec 2024 11:48:50 +0000
Message-ID: <356778.rc1893845110@nixpkgs.nixlore.dev>
In-Reply-To: <356778@nixpkgs.nixlore.dev>
References: <356778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356778#discussion_r1893845110
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfv/default.nix b/pkgs/development/python-modules/cfv/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "cfv";
> +  version = "3.1.0";
> +

```suggestion
  pyproject = true;
```
Even packages without a pyproject.toml should use the new builder.
