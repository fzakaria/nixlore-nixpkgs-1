From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineWow64Packages.unstableFull: 9.12 -> 9.13
Date: Mon, 29 Jul 2024 12:11:42 +0000
Message-ID: <327371.c2255765247@nixpkgs.nixlore.dev>
In-Reply-To: <327371@nixpkgs.nixlore.dev>
References: <327371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327371#issuecomment-2255765247
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wine 9.14 is out. wine-staging has the same problem. However, I did notice something strange. If I `nix build .#legacyPackages.x86_64-{darwin,linux}.wine64Packages.staging` on the updated branch, it fails as above. If I run the build manually, the patch applies successfully (along with the others). It makes no sense.
