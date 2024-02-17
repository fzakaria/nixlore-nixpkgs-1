From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf_25: 25.2 -> 25.3
Date: Sat, 17 Feb 2024 15:34:47 +0000
Message-ID: <289224.c1950237719@nixpkgs.nixlore.dev>
In-Reply-To: <289224@nixpkgs.nixlore.dev>
References: <289224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289224#issuecomment-1950237719
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe because we know that python test is specifically broken, we should mark it broken?

The C++ library (`pkgs.protobuf_25`) itself is not broken. Also, the only version of the python bindings that exist in nixpkgs (i.e. `python3Packages.protobuf`) is built against the default protobuf (24.4 currently) and is not broken.
So no package is actually broken currently.
