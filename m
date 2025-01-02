From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.tika-client: 0.7.0 -> 0.8.1
Date: Thu, 02 Jan 2025 18:09:43 +0000
Message-ID: <368488.rc1901136815@nixpkgs.nixlore.dev>
In-Reply-To: <368488.patch.040ef3ec0856@nixpkgs.nixlore.dev>
References: <368488@nixpkgs.nixlore.dev> <368488.patch.040ef3ec0856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368488#discussion_r1901136815
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tika-client/default.nix b/pkgs/development/python-modules/tika-client/default.nix
> @@ -9,16 +9,16 @@
>  
>  buildPythonPackage rec {
>    pname = "tika-client";
> -  version = "0.7.0";
> +  version = "0.8.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
