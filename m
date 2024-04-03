From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pytensor: 2.18.6 -> 2.20.0
Date: Wed, 03 Apr 2024 13:18:27 +0000
Message-ID: <294574.c2034593051@nixpkgs.nixlore.dev>
In-Reply-To: <294574@nixpkgs.nixlore.dev>
References: <294574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294574#issuecomment-2034593051
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python312Packages.pytensor` is also broken on `master` because its dependency `python312Packages.numba-scipy` fails to build.
cc @Etjean
