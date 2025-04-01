From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rdbtools: init at 0.1.15
Date: Tue, 01 Apr 2025 15:36:34 +0000
Message-ID: <393135.c2769785490@nixpkgs.nixlore.dev>
In-Reply-To: <393135@nixpkgs.nixlore.dev>
References: <393135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393135#issuecomment-2769785490
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I re-enabled the tests, skipping the one failing test, and replacing some (removed) `self.assert_` / `self.assertEquals` usages. I also sent the patch upstream, though it seems somewhat inactive. Still better than not running any tests at all IMHO.
