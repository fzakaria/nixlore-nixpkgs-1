From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf_25: 25.2 -> 25.3
Date: Fri, 16 Feb 2024 10:28:48 +0000
Message-ID: <289224.c1948123479@nixpkgs.nixlore.dev>
In-Reply-To: <289224@nixpkgs.nixlore.dev>
References: <289224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289224#issuecomment-1948123479
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.protobuf` builds fine on `master` because it relies on the sources of `pkgs.protobuf`, which is `protobuf_24`.
What doesn't build is the python bindings of `protobuf_25` (which cannot be directly built, you can however set `protobuf = protobuf_25;` in `all-packages.nix`).
