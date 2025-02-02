From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python312Packages.vllm: 0.5.3.post1 -> 0.6.3.post1; add aarch64-linux support
Date: Sun, 02 Feb 2025 22:46:14 +0000
Message-ID: <351805.c2629594192@nixpkgs.nixlore.dev>
In-Reply-To: <351805@nixpkgs.nixlore.dev>
References: <351805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351805#issuecomment-2629594192
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- python3Packages.ray merged in https://github.com/NixOS/nixpkgs/pull/378935
- python3Packages.cupy merged in https://github.com/NixOS/nixpkgs/pull/378958
- python3Packages.torch merged in https://github.com/NixOS/nixpkgs/pull/378960

@conroy-cheers all that remains are the changes in `pkgs/development/python-modules/vllm/default.nix`
