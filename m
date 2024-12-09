From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Mon, 09 Dec 2024 12:30:14 +0000
Message-ID: <360310.rc1875901666@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1875901666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libbs/default.nix b/pkgs/development/python-modules/libbs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    platformdirs
> +    filelock
> +  ];
> +
> +  pythonImportsCheck = [ "libbs" ];
> +
> +  meta = {
> +    description = "A library for writing plugins in any decompiler: includes API lifting, common data formatting, and GUI abstraction";

```suggestion
    description = "Library for writing plugins in any decompiler: includes API lifting, common data formatting, and GUI abstraction";
```
