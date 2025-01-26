From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gg-jj: fetchCargoTarball -> fetchCargoVendor
Date: Sun, 26 Jan 2025 17:12:44 +0000
Message-ID: <377033.c2614511403@nixpkgs.nixlore.dev>
In-Reply-To: <377033@nixpkgs.nixlore.dev>
References: <377033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377033#issuecomment-2614511403
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we even need to explicitly use `fetchCargoVendor` here? Since #356811 is resolved, looks like we can just do cargoHash + useFetchCargoVendor + cargoRoot here

EDIT: Looks like the preBuild patch might cause issues... Hmm
