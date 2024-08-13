From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Tue, 13 Aug 2024 22:38:33 +0000
Message-ID: <332752.rc1716032526@nixpkgs.nixlore.dev>
In-Reply-To: <332752.patch.4cc5dee048cb@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.patch.4cc5dee048cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1716032526
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/web.nix b/pkgs/build-support/compress-drv/web.nix
> @@ -132,8 +132,10 @@ drv:
>      # https://github.com/NixOS/nixpkgs/pull/332752#issuecomment-2275110390
>      zstd = "${lib.getExe zstd} --force --keep --quiet -19 {}";
>    },
> +  extraFindOperands ? "",

Please add this to the documentation of the Inputs section.
