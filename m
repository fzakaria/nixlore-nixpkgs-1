From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enableAllTerminfo: re-add unbroken contour
Date: Wed, 27 Nov 2024 16:11:01 +0000
Message-ID: <359542.c2504267329@nixpkgs.nixlore.dev>
In-Reply-To: <359542@nixpkgs.nixlore.dev>
References: <359542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359542#issuecomment-2504267329
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should ask the maintainer of contour (@moni-dz) if they have bandwidth to fix breakage, considering last time this was broken a little over a year, I think it's good to have someone designated to fix it in case of breakage again.

yeah especially for linux, I can only test and build on `aarch64-darwin` relatively quick, and checking contour's CMakeLists.txt to replace all the vendored dependencies takes quite a bit of my time

> broken a little over a year

part of it is because contour started using newer `apple-sdk` versions that didn't exist prior to the darwin SDK rework
