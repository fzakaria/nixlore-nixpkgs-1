From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 02 Apr 2024 16:06:22 +0000
Message-ID: <299409.rc1548167941@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1546702688@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1546702688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1548167941
X-GitHub-Login: djacu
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

Done!
