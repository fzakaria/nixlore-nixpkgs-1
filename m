From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtk_uart: init at 0.1.1
Date: Tue, 01 Apr 2025 16:07:05 +0000
Message-ID: <394579.c2769876794@nixpkgs.nixlore.dev>
In-Reply-To: <394579@nixpkgs.nixlore.dev>
References: <394579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394579#issuecomment-2769876794
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also added the  `useFetchCargoVendor` due to:
```
[nix-shell:~/nixpkgs]$ nix-build -A mtk_uart
evaluation warning: rustPlatform.fetchCargoTarball is deprecated in favor of rustPlatform.fetchCargoVendor.
                    If you are using buildRustPackage, try setting useFetchCargoVendor = true and regenerating cargoHash.
                    See the 25.05 release notes for more information.
/nix/store/msy8mfjssx704s28xzd8cjzd5mswphyl-mtk_uartboot-0.1.1
```
