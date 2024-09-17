From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.0 -> 0.9.2
Date: Tue, 17 Sep 2024 06:19:47 +0000
Message-ID: <342231.c2354626845@nixpkgs.nixlore.dev>
In-Reply-To: <342231@nixpkgs.nixlore.dev>
References: <342231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342231#issuecomment-2354626845
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to upstream, files under `extra/` are not considered as conventional tests and should not be included in the test suite.
I then dropped the related patches and references to `extra` in the derivation.
