From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.arrow: fix build v14.0.0.2
Date: Thu, 29 Feb 2024 00:27:52 +0000
Message-ID: <292149.c1970161223@nixpkgs.nixlore.dev>
In-Reply-To: <292149@nixpkgs.nixlore.dev>
References: <292149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292149#issuecomment-1970161223
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For SIMD support via `xsimd` on `darwin-aarch64`, seems that things need to be tweaked for darwin there https://github.com/NixOS/nixpkgs/blob/c8e74c2f83fe12b4e5a8bd1abbc090575b0f7611/pkgs/development/libraries/xsimd/default.nix#L18C1-L21C47
