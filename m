From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.miasm: init at 0.1.5-unstable-2024-04-28
Date: Sat, 11 May 2024 17:51:57 +0000
Message-ID: <310791.rc1597485275@nixpkgs.nixlore.dev>
In-Reply-To: <310791.patch.8453b72834b6@nixpkgs.nixlore.dev>
References: <310791@nixpkgs.nixlore.dev> <310791.patch.8453b72834b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310791#discussion_r1597485275
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miasm/default.nix b/pkgs/development/python-modules/miasm/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  dependencies = [ gcc ];
> +
> +  pythonImportsCheck = [ "miasm" ];
> +
> +  meta = {
> +    description = "Reverse engineering framework in Python ";
> +    homepage = "https://github.com/cea-sec/miasm";
> +    license = lib.licenses.gpl2;

According to a couple of file headers (e.g., https://github.com/cea-sec/miasm/blob/master/miasm/os_dep/win_api_x86_32_seh.py), the license is GPLv2+.

```suggestion
    license = lib.licenses.gpl2Plus;
```
