From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.1.30 -> 0.1.31
Date: Sun, 14 Apr 2024 00:00:04 +0000
Message-ID: <303708.rc1564331308@nixpkgs.nixlore.dev>
In-Reply-To: <303708.rc1563853749@nixpkgs.nixlore.dev>
References: <303708@nixpkgs.nixlore.dev> <303708.rc1563853749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303708#discussion_r1564331308
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -55,13 +56,20 @@ let
>    };
>  
>  
> -  validAccel = lib.assertOneOf "ollama.acceleration" acceleration [ null "rocm" "cuda" ];
> -
> +  validateAccel = lib.assertOneOf "ollama.acceleration" acceleration [ null "rocm" "cuda" ];

Thank you; I was unaware of nix's `assert` language feature.
