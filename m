From: "rsmyth-ecmi" <rsmyth-ecmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gcc-arm-embedded-14
Date: Thu, 13 Mar 2025 18:17:48 +0000
Message-ID: <385908.c2722316243@nixpkgs.nixlore.dev>
In-Reply-To: <385908@nixpkgs.nixlore.dev>
References: <385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385908#issuecomment-2722316243
X-GitHub-Login: rsmyth-ecmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently Nix assume newlib-nano is an alias for newlib
https://github.com/NixOS/nixpkgs/blob/179281edd732072ef17b1743e26632d8d20426da/pkgs/development/compilers/gcc/common/configure-flags.nix#L100
