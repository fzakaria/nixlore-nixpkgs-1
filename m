From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monkeysAudio: 10.76 -> 10.81
Date: Sat, 30 Nov 2024 17:57:34 +0000
Message-ID: <360264.rc1864396786@nixpkgs.nixlore.dev>
In-Reply-To: <360264.patch.ddeb99747d98@nixpkgs.nixlore.dev>
References: <360264@nixpkgs.nixlore.dev> <360264.patch.ddeb99747d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360264#discussion_r1864396786
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monkeysAudio/package.nix b/pkgs/by-name/mo/monkeysAudio/package.nix
> @@ -5,15 +5,20 @@
> [...]
> -    hash = "sha256-ropQZraOombq6zG5vXU/kBtQggy30ErbU79gbEtrIxs=";
> +    hash = "sha256-sI2u+H/ewva9r+g5xSNqal0DMul+a9Y4FV6dEzulvSI=";
>      stripRoot = false;
>    };
> +
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-std=c++11"
> +  ];

Would be nice to comment here what kind of errors have your experienced that made you put this, and how did you realize this is the way to fix the issue you experienced.
