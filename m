From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.vallox-websocket-api: 3.3.0 -> 4.0.0
Date: Mon, 27 Nov 2023 19:56:43 +0000
Message-ID: <265430.rc1406679613@nixpkgs.nixlore.dev>
In-Reply-To: <265430.patch.208247d86dfc@nixpkgs.nixlore.dev>
References: <265430@nixpkgs.nixlore.dev> <265430.patch.208247d86dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265430#discussion_r1406679613
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vallox-websocket-api/default.nix b/pkgs/development/python-modules/vallox-websocket-api/default.nix
> @@ -37,12 +39,15 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> -  pythonImportsCheck = [ "vallox_websocket_api" ];
> +  pythonImportsCheck = [
> +    "vallox_websocket_api"
> +  ];

```suggestion
  pythonImportsCheck = [ "vallox_websocket_api" ];
```
