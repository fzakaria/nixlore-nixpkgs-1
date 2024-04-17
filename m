From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ligo:_1.4.0_=E2=86=92_1.6.0?=
Date: Wed, 17 Apr 2024 09:16:35 +0000
Message-ID: <304720.rc1568511267@nixpkgs.nixlore.dev>
In-Reply-To: <304720.patch.4922992a0464@nixpkgs.nixlore.dev>
References: <304720@nixpkgs.nixlore.dev> <304720.patch.4922992a0464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304720#discussion_r1568511267
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -15,12 +15,12 @@
> [...]
> -  version = "1.4.0";
> +  version = "1.6.0";
>    src = fetchFromGitLab {
>      owner = "ligolang";
>      repo = "ligo";
>      rev = version;
> -    sha256 = "sha256-N2RkeKJ+lEyNJwpmF5sORmOkDhNmTYRYAgvyR7Pc5EI=";
> +    sha256 = "sha256-ZPHOgozuUij9+4YXZTnn1koddQEQZe/yrpb+OPHO+nA=";

```suggestion
    hash = "sha256-ZPHOgozuUij9+4YXZTnn1koddQEQZe/yrpb+OPHO+nA=";
```
