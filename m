From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.gotenberg-client: 0.7.0 -> 0.8.2
Date: Thu, 02 Jan 2025 18:08:08 +0000
Message-ID: <368486.rc1901133354@nixpkgs.nixlore.dev>
In-Reply-To: <368486.patch.6e0d5066693d@nixpkgs.nixlore.dev>
References: <368486@nixpkgs.nixlore.dev> <368486.patch.6e0d5066693d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368486#discussion_r1901133354
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gotenberg-client/default.nix b/pkgs/development/python-modules/gotenberg-client/default.nix
> @@ -9,16 +9,16 @@
>  }:
>  buildPythonPackage rec {
>    pname = "gotenberg-client";
> -  version = "0.7.0";
> +  version = "0.8.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
