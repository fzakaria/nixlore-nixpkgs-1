From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pygls: 1.1.1 -> 1.1.2
Date: Mon, 06 Nov 2023 00:31:02 +0000
Message-ID: <265717.rc1382685075@nixpkgs.nixlore.dev>
In-Reply-To: <265717.patch.c53a7c6c0422@nixpkgs.nixlore.dev>
References: <265717@nixpkgs.nixlore.dev> <265717.patch.c53a7c6c0422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265717#discussion_r1382685075
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
> @@ -49,9 +49,9 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "pygls" ];
>  
>    meta = with lib; {
> -    changelog = "https://github.com/openlawlibrary/pygls/blob/${src.rev}/CHANGELOG.md";
>      description = "Pythonic generic implementation of the Language Server Protocol";
>      homepage = "https://github.com/openlawlibrary/pygls";
> +    changelog = "https://github.com/openlawlibrary/pygls/blob/v${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/openlawlibrary/pygls/blob/${src.rev}/CHANGELOG.md";
```
`src.rev` already includes the prefix `v`.
