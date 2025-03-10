From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trawl: init at 0.2.5
Date: Mon, 10 Mar 2025 10:33:50 +0000
Message-ID: <388656.c2710119247@nixpkgs.nixlore.dev>
In-Reply-To: <388656@nixpkgs.nixlore.dev>
References: <388656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388656#issuecomment-2710119247
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the CI:

> rustPlatform.fetchCargoTarball is deprecated in favor of rustPlatform.fetchCargoVendor.
  If you are using buildRustPackage, try setting useFetchCargoVendor = true and regenerating cargoHash.
  See the 25.05 release notes for more information.
