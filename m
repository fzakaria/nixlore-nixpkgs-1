From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.44.1 -> 1.46.0 (fix build and outdated electron)
Date: Tue, 18 Jun 2024 14:17:20 +0000
Message-ID: <320554.rc1644549650@nixpkgs.nixlore.dev>
In-Reply-To: <320554.patch.16fc7e414655@nixpkgs.nixlore.dev>
References: <320554@nixpkgs.nixlore.dev> <320554.patch.16fc7e414655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320554#discussion_r1644549650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltachat2/default.nix b/pkgs/development/python-modules/deltachat2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    ];
> +  };
> +
> +  pythonImportsCheck = [ "deltachat2" ];
> +
> +  meta = with lib; {
> +    description = "Client library for Delta Chat core JSON-RPC interface";
> +    homepage = "https://pypi.org/project/deltachat2/";

```suggestion
    homepage = "https://github.com/adbenitez/deltachat2";
```
