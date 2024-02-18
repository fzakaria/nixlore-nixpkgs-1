From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] napari: 0.4.18 -> 0.4.19
Date: Sun, 18 Feb 2024 15:30:08 +0000
Message-ID: <289733.rc1493789851@nixpkgs.nixlore.dev>
In-Reply-To: <289733.rc1493785960@nixpkgs.nixlore.dev>
References: <289733@nixpkgs.nixlore.dev> <289733.rc1493785960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289733#discussion_r1493789851
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari-console/default.nix b/pkgs/development/python-modules/napari-console/default.nix
> @@ -12,16 +12,16 @@
> [...]
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner = "napari";
> -    repo = pname;
> +    repo = "napari-console";

https://github.com/NixOS/nixpkgs/issues/277994
