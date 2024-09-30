From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix darwin build failure by changing dependency version
Date: Mon, 30 Sep 2024 00:55:16 +0000
Message-ID: <345356.rc1780267593@nixpkgs.nixlore.dev>
In-Reply-To: <345356.rc1780257086@nixpkgs.nixlore.dev>
References: <345356@nixpkgs.nixlore.dev> <345356.rc1780257086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345356#discussion_r1780267593
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -93,7 +93,7 @@ let
>      ];
>    };
>  
> -  metalFrameworks = with darwin.apple_sdk_11_0.frameworks; [
> +  metalFrameworks = with darwin.apple_sdk.frameworks; [

11.0 is the best we have at the moment. (It'll be bumped to 11.3 soon, but that's just a minor release of Big Sur.)
