From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rcon: init at 2.4.9
Date: Tue, 13 Jan 2026 20:08:19 +0000
Message-ID: <423385.rc2687969313@nixpkgs.nixlore.dev>
In-Reply-To: <423385.patch.8f44366127a8@nixpkgs.nixlore.dev>
References: <423385@nixpkgs.nixlore.dev> <423385.patch.8f44366127a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423385#discussion_r2687969313
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rcon/default.nix b/pkgs/development/python-modules/rcon/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pytestCheckHook,
> +}:
> +buildPythonPackage rec {
> +  pname = "rcon";
> +  version = "2.4.9";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.10";

These Pythons are no longer supported in nixpkgs.

```suggestion
```
