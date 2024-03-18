From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: update stackage and hackage
Date: Mon, 18 Mar 2024 21:53:59 +0000
Message-ID: <296524.c2005112194@nixpkgs.nixlore.dev>
In-Reply-To: <296524@nixpkgs.nixlore.dev>
References: <296524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296524#issuecomment-2005112194
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `futhark` breakage is because of a requirement for the newest version of `zlib`, which I assume will make its way into Stackage eventually, so no reason for Nixpkgs to do anything.
