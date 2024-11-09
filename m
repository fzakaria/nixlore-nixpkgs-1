From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Acter
Date: Sat, 09 Nov 2024 10:24:05 +0000
Message-ID: <352997.c2466161886@nixpkgs.nixlore.dev>
In-Reply-To: <352997@nixpkgs.nixlore.dev>
References: <352997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352997#issuecomment-2466161886
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a small correction - Acter is not GPLv3 but uses its own custom (non-FOSS) license that would turn into AGPLv3 after a given date. I'm not sure how to model this in Nixpkgs but it's pretty similar to MariaDB's Business Source License which I believe we already have here.
