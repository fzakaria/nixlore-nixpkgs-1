From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {buildRustPackage,fetchCargoTarball,fetchCargoVendor}: respect cargoRoot
Date: Tue, 26 Nov 2024 07:52:50 +0000
Message-ID: <350541.c2499905852@nixpkgs.nixlore.dev>
In-Reply-To: <350541@nixpkgs.nixlore.dev>
References: <350541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350541#issuecomment-2499905852
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should have been able to do `depsExtraArgs = { sourceRoot = "${src.name}/${cargoRoot}"; }` as an alternative.
However I made a mistake and it doesn't work currently.
See https://github.com/NixOS/nixpkgs/pull/359211
