From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Thu, 17 Oct 2024 11:22:15 +0000
Message-ID: <348417.rc1804586849@nixpkgs.nixlore.dev>
In-Reply-To: <348417.patch.f9d8517d5d23@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev> <348417.patch.f9d8517d5d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#discussion_r1804586849
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -1,37 +1,45 @@
> [...]
> +  wrapQtAppsHook,
> +  python3,
> +}:
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "lenovo-legion-app";
> -  version = "0.0.12";
> +  version = "0.0.18";

Following the [versioning convention](https://github.com/NixOS/nixpkgs/blob/0a0c9e56cd7cfe1b18745fd5c6c741a3d1b6a0ca/pkgs/README.md#versioning):

```suggestion
  version = "0.0.18-unstable-2024-09-22";
```

The commit title should also be changed to:
```
lenovo-legion: 0.0.12 -> 0.0.18-unstable-2024-09-22
```
