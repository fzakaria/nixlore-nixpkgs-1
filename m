From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urwidgets: init at v0.1.1
Date: Thu, 14 Dec 2023 23:52:37 +0000
Message-ID: <273552.rc1427415831@nixpkgs.nixlore.dev>
In-Reply-To: <273552.patch.3cfe7c8a56c6@nixpkgs.nixlore.dev>
References: <273552@nixpkgs.nixlore.dev> <273552.patch.3cfe7c8a56c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273552#discussion_r1427415831
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urwidgets/default.nix b/pkgs/development/python-modules/urwidgets/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, urwid
> +, wheel
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "urwidgets";
> +  version = "0.1.1";
> +  pyproject = true;

```suggestion
  pyproject = true;
  disabled = pythonOlder "3.7";
```
