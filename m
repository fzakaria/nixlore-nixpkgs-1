From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ssh-mitm:_3.0.2_=E2=86=92_4.1.1?=
Date: Sat, 11 May 2024 14:43:37 +0000
Message-ID: <308093.rc1597459183@nixpkgs.nixlore.dev>
In-Reply-To: <308093.patch.5ae544390a02@nixpkgs.nixlore.dev>
References: <308093@nixpkgs.nixlore.dev> <308093.patch.5ae544390a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308093#discussion_r1597459183
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-mitm/default.nix b/pkgs/tools/security/ssh-mitm/default.nix
> @@ -3,36 +3,22 @@
> [...]
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = "refs/tags/${version}";
>      hash = "sha256-koV7g6ZmrrXk60rrDP8BwrDZk3shiyJigQgNcb4BASE=";
> +    # Correct hash does not seems to build ??
> +    #hash = "sha256-Uf1B7oEZyNWj4TjrLvEfFdxsvsGeMLXFsSdxGLUV4ZU=";
>    };

```suggestion

nativeBuildInputs = [ python3Packages.setuptools];

```
