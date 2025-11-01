From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastf1: init at 3.6.0
Date: Sat, 01 Nov 2025 06:41:42 +0000
Message-ID: <418309.rc2483157331@nixpkgs.nixlore.dev>
In-Reply-To: <418309.patch.f04dd1871e5d@nixpkgs.nixlore.dev>
References: <418309@nixpkgs.nixlore.dev> <418309.patch.f04dd1871e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418309#discussion_r2483157331
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastf1/default.nix b/pkgs/development/python-modules/fastf1/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  pythonRelaxDeps = [ "websockets" ];
> +
> +  pythonImportsCheck = [ "fastf1" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/theOehrly/Fast-F1/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/theOehrly/Fast-F1/releases/tag/${src.tag}";
```
