From: "rsmyth-ecmi" <rsmyth-ecmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gcc-arm-embedded-14
Date: Thu, 13 Mar 2025 18:05:27 +0000
Message-ID: <385908.c2722282322@nixpkgs.nixlore.dev>
In-Reply-To: <385908@nixpkgs.nixlore.dev>
References: <385908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385908#issuecomment-2722282322
X-GitHub-Login: rsmyth-ecmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#51907 
pkgsCross.arm-embedded is not a replacement for gcc-arm-embedded yet. Mainly because of the issue brought up in the above issue, `arm-none-eabi-ld: cannot find -lc_nano`

> It seems libc_nano is part of newlib-nano, which is included in arm’s gcc distrubution. In the mean time, pkgsCross.arm-embedded.buildPackages.gcc depends on newlib, which is not the same.
