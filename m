From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eval-type-backport: 0.1.3 -> 0.2.2
Date: Sun, 22 Dec 2024 14:21:05 +0000
Message-ID: <367228.rc1894949116@nixpkgs.nixlore.dev>
In-Reply-To: <367228.patch.c97d875d350a@nixpkgs.nixlore.dev>
References: <367228@nixpkgs.nixlore.dev> <367228.patch.c97d875d350a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367228#discussion_r1894949116
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eval-type-backport/default.nix b/pkgs/development/python-modules/eval-type-backport/default.nix
> @@ -25,6 +25,8 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  passthru.updateScript = nix-update-script { };

```suggestion
```
`updateScript` is automatically set for packages using `buildPythonPackage`
