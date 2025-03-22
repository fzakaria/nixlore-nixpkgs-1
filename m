From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] build-support/php: support `lib.extendMkDerivation`
Date: Sat, 22 Mar 2025 14:20:33 +0000
Message-ID: <391058.c2745292648@nixpkgs.nixlore.dev>
In-Reply-To: <391058@nixpkgs.nixlore.dev>
References: <391058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391058#issuecomment-2745292648
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke (at least) `phpPackages.phpstan` and `phpPackages.php-codesniffer`.
(Hash mismatch)
