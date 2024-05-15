From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fw-ectool: unstable-2022-12-03 -> 0-unstable-2023-12-15, switch upstream
Date: Wed, 15 May 2024 05:55:11 +0000
Message-ID: <302719.c2111640756@nixpkgs.nixlore.dev>
In-Reply-To: <302719@nixpkgs.nixlore.dev>
References: <302719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302719#issuecomment-2111640756
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `cros_ec_lpcs` module shows up in `lsmod`. I'm not sure what changed, but I tried again with the same package and same commit hash, and also by building the upstream code from source, and both times it worked. Maybe some driver update somewhere fixed it? Anyway, now I don't need to worry about upstream breaking https://github.com/io12/nixos-framework-led.
