From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Mon, 01 Apr 2024 18:40:27 +0000
Message-ID: <299409.rc1546702688@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.ad9df7e5d7cc@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.ad9df7e5d7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1546702688
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -64,6 +64,9 @@ let
>      # linux kernel configuration
>      kernel = callLibs ./kernel.nix;
>  
> +    # network
> +    network = callLibs ./network;

Could you also add it in `doc/default.nix`?
