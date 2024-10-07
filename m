From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/architectures: add sapphirerapids/emeraldrapids
Date: Mon, 07 Oct 2024 10:58:34 +0000
Message-ID: <347061.rc1789996302@nixpkgs.nixlore.dev>
In-Reply-To: <347061.rc1789993883@nixpkgs.nixlore.dev>
References: <347061@nixpkgs.nixlore.dev> <347061.rc1789993883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347061#discussion_r1789996302
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
> @@ -26,6 +26,7 @@ rec {
>      cooperlake     = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
>      tigerlake      = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];
>      alderlake      = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2"          "fma"        ];
> +    sapphirerapids = [ "sse3" "ssse3" "sse4_1" "sse4_2"         "aes" "avx" "avx2" "avx512" "fma"        ];

Ok. Looks correct to me. This is /proc/cpuinfo: https://gist.github.com/Mic92/a04ce8f76efded149c19351d649670d7
