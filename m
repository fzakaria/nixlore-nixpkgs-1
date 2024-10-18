From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Fri, 18 Oct 2024 18:10:31 +0000
Message-ID: <348417.rc1806855983@nixpkgs.nixlore.dev>
In-Reply-To: <348417.patch.f9d8517d5d23@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev> <348417.patch.f9d8517d5d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#discussion_r1806855983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -1,37 +1,45 @@
> [...]
>  
>    sourceRoot = "${src.name}/python/legion_linux";
>  
>    nativeBuildInputs = [ wrapQtAppsHook ];
>  
>    propagatedBuildInputs = with python3.pkgs; [
> -    pyqt5
>      pyqt6

That was wild and shouldn't have worked.
