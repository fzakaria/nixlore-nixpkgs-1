From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {buildRustPackage,fetchCargoTarball,fetchCargoVendor}: respect cargoRoot
Date: Sun, 17 Nov 2024 23:51:15 +0000
Message-ID: <350541.c2481681630@nixpkgs.nixlore.dev>
In-Reply-To: <350541@nixpkgs.nixlore.dev>
References: <350541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350541#issuecomment-2481681630
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, you can resort to just using mkDerivation with manually specifying cargoDeps and using the rust setup hook.
See mouse-actions-gui for an example.
