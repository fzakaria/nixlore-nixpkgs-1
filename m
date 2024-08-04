From: "sigmike" <sigmike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdevicechooser: init at 1.1
Date: Sun, 04 Aug 2024 14:54:02 +0000
Message-ID: <332235.rc1703243384@nixpkgs.nixlore.dev>
In-Reply-To: <332235.rc1703232689@nixpkgs.nixlore.dev>
References: <332235@nixpkgs.nixlore.dev> <332235.rc1703232689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332235#discussion_r1703243384
X-GitHub-Login: sigmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -60,6 +60,16 @@ stdenv.mkDerivation rec {
>      "-Wno-dev"
>    ];
>  
> +  installPhase = ''

Indeed. I did that, thank you for the suggestion.
