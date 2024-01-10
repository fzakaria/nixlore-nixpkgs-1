From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Wed, 10 Jan 2024 03:07:12 +0000
Message-ID: <279879.rc1446833205@nixpkgs.nixlore.dev>
In-Reply-To: <279879.patch.cf50dc922908@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev> <279879.patch.cf50dc922908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#discussion_r1446833205
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dploot/default.nix b/pkgs/development/python-modules/dploot/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  pythonImportsCheck = [ "dploot" ];
> +
> +  # No tests
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://github.com/zblurx/dploot";

```suggestion
    homepage = "https://github.com/zblurx/dploot";
    changelog = "https://github.com/zblurx/dploot/releases/tag/${version}";
```
