From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drop nix 2.18
Date: Wed, 04 Dec 2024 01:29:36 +0000
Message-ID: <359215.c2515965863@nixpkgs.nixlore.dev>
In-Reply-To: <359215@nixpkgs.nixlore.dev>
References: <359215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359215#issuecomment-2515965863
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny. We just reverted the tarball-mirror script to 2.18, since newer release broke the API to check for valid store paths.

https://github.com/NixOS/infra/commit/e8ae7d8c0bf1ea4ff364236b4590d8aff7dfdc2b

https://matrix.to/#/!sUXcTulPzyhnqOiFPL:helsinki-systems.de/$hyLkcAg8VmWY-YD0d5_q-X3aV_BdL4Fczkdia_XPNXs?via=helsinki-systems.de&via=matrix.org&via=nixos.dev
