From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] napari: 0.4.18 -> 0.4.19
Date: Sun, 18 Feb 2024 15:11:02 +0000
Message-ID: <289733.rc1493785960@nixpkgs.nixlore.dev>
In-Reply-To: <289733.patch.693a5c335c0a@nixpkgs.nixlore.dev>
References: <289733@nixpkgs.nixlore.dev> <289733.patch.693a5c335c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289733#discussion_r1493785960
X-GitHub-Login: SomeoneSerge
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

I don't mind, but it's a redundant diff (did `nix-update` do that?)
