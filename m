From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 2.11.6 -> 2.12.1
Date: Mon, 23 Sep 2024 19:55:22 +0000
Message-ID: <343643.rc1771998701@nixpkgs.nixlore.dev>
In-Reply-To: <343643.patch.325c42a31504@nixpkgs.nixlore.dev>
References: <343643@nixpkgs.nixlore.dev> <343643.patch.325c42a31504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343643#discussion_r1771998701
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -225,7 +225,8 @@ python.pkgs.buildPythonApplication rec {
>      pytest-httpx
>      pytest-mock
>      pytest-rerunfailures
> -    pytest-xdist
> +    # used by upstream but unflaky in nix, TODO: investigate why
> +    # pytest-xdist

```
__main__.py: error: unrecognized arguments: --numprocesses --maxprocesses=16 src
```
