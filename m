From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcipy: init at 0.6.0
Date: Wed, 30 Oct 2024 09:56:16 +0000
Message-ID: <341906.rc1822255542@nixpkgs.nixlore.dev>
In-Reply-To: <341906.patch.aa5a815549e1@nixpkgs.nixlore.dev>
References: <341906@nixpkgs.nixlore.dev> <341906.patch.aa5a815549e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341906#discussion_r1822255542
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hcipy/default.nix b/pkgs/development/python-modules/hcipy/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "hcipy";
> +  version = "0.6.0";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.7";

```suggestion
```
nixpkgs doesn't have that old Python
