From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {libqalculate, qalculate-gtk, qalculate-qt}: 4.8.1 -> 4.9.0
Date: Thu, 30 Nov 2023 08:39:02 +0000
Message-ID: <271142.rc1410329780@nixpkgs.nixlore.dev>
In-Reply-To: <271142.patch.08cdc6a005fd@nixpkgs.nixlore.dev>
References: <271142@nixpkgs.nixlore.dev> <271142.patch.08cdc6a005fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271142#discussion_r1410329780
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/qalculate-gtk/default.nix b/pkgs/applications/science/math/qalculate-gtk/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "4.9.0";
>  
>    src = fetchFromGitHub {
>      owner = "qalculate";
>      repo = "qalculate-gtk";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-bG0hui5GjHWHny/8Rq5sZGz3s5rYnYlpc+K8I/LwDto=";
> +    sha256 = "sha256-rQxOOxM4TazkDs/H3KEPbdo6WBl0ptyAlZwv8nnGMss=";

```suggestion
    hash = "sha256-rQxOOxM4TazkDs/H3KEPbdo6WBl0ptyAlZwv8nnGMss=";
```
