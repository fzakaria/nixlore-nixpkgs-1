From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torch-xla: init at 2.1.0
Date: Mon, 05 Feb 2024 02:09:43 +0000
Message-ID: <286340.rc1477576329@nixpkgs.nixlore.dev>
In-Reply-To: <286340.patch.84b7ff814f96@nixpkgs.nixlore.dev>
References: <286340@nixpkgs.nixlore.dev> <286340.patch.84b7ff814f96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286340#discussion_r1477576329
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloud-tpu-client/default.nix b/pkgs/development/python-modules/cloud-tpu-client/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "cloud-tpu-client";
> +  version = "0.10";
> +  format = "wheel";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    pname = builtins.replaceStrings ["-"] ["_"] pname;

```suggestion
    pname = "cloud_tpu_client";
```
