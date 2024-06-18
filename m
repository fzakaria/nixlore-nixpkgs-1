From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qcodes: 0.44.1 -> 0.45.0
Date: Tue, 18 Jun 2024 12:49:09 +0000
Message-ID: <320532.rc1644410479@nixpkgs.nixlore.dev>
In-Reply-To: <320532.patch.1ad3336fe847@nixpkgs.nixlore.dev>
References: <320532@nixpkgs.nixlore.dev> <320532.patch.1ad3336fe847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320532#discussion_r1644410479
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
> @@ -97,6 +109,34 @@ buildPythonPackage rec {
>      xarray
>    ] ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
>  
> +  passthru.optional-dependencies = {

```suggestion
  optional-dependencies = {
```
We no longer need `passthru`.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
