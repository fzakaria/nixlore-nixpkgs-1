From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libratbag: fix ratbagctl execution
Date: Fri, 17 May 2024 15:10:23 +0000
Message-ID: <312411.rc1605162435@nixpkgs.nixlore.dev>
In-Reply-To: <312411.rc1605099028@nixpkgs.nixlore.dev>
References: <312411@nixpkgs.nixlore.dev> <312411.rc1605099028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312411#discussion_r1605162435
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libratbag/default.nix b/pkgs/os-specific/linux/libratbag/default.nix
> @@ -12,14 +12,14 @@ stdenv.mkDerivation rec {
>      rev    = "v${version}";
>      sha256 = "sha256-TQ8DVj4yqq3IA0oGnLDz+QNTyNRmGqspEjkPeBmXNew=";
>    };
> -

Not sure where it went honestly
