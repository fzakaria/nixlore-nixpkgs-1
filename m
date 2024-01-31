From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.2.0
Date: Wed, 31 Jan 2024 11:24:31 +0000
Message-ID: <285249.rc1472685619@nixpkgs.nixlore.dev>
In-Reply-To: <285249.patch.1c0b570a9ae5@nixpkgs.nixlore.dev>
References: <285249@nixpkgs.nixlore.dev> <285249.patch.1c0b570a9ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285249#discussion_r1472685619
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -15,14 +15,14 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "pytorch";
>      repo = "audio";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-kSBDQtOi0ZEnIg801kTtvqBAEbzaUNhWG/9jot2O3o4=";
> +    hash = "";

You miss a hash here :)
