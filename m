From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.slixmpp: 1.8.5 -> 1.8.6
Date: Tue, 31 Dec 2024 15:43:44 +0000
Message-ID: <369646.rc1900170401@nixpkgs.nixlore.dev>
In-Reply-To: <369646.patch.dd2f21b54cbf@nixpkgs.nixlore.dev>
References: <369646@nixpkgs.nixlore.dev> <369646.patch.dd2f21b54cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369646#discussion_r1900170401
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slixmpp/default.nix b/pkgs/development/python-modules/slixmpp/default.nix
> @@ -14,14 +14,14 @@
>  
>  buildPythonPackage rec {
>    pname = "slixmpp";
> -  version = "1.8.5";
> +  version = "1.8.6";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
