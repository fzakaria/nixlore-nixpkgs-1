From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-03-13
Date: Thu, 14 Mar 2024 10:06:31 +0000
Message-ID: <295458.c1997082242@nixpkgs.nixlore.dev>
In-Reply-To: <295458@nixpkgs.nixlore.dev>
References: <295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295458#issuecomment-1997082242
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `gdal` now fails tests
  * on x86_64-linux reproduced a couple times locally:
    https://cache.nixos.org/log/fh7hvz7i5m1jhhm3swrf2wmnl2kggvgj-gdal-3.8.4.drv
  * on aarch64-linux it looks the same:
    https://hydra.nixos.org/build/253065498/nixlog/2/tail
  * maintainers (just subset for now): @imincik, @dotlambda 
  * https://github.com/NixOS/nixpkgs/pull/295857
