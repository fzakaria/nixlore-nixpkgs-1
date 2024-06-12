From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages; changing a packages revision doens't update its pkg-db id
Date: Wed, 12 Jun 2024 21:40:19 +0000
Message-ID: <318837.c2163948723@nixpkgs.nixlore.dev>
In-Reply-To: <318837@nixpkgs.nixlore.dev>
References: <318837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318837#issuecomment-2163948723
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I e the package id (what cabal uses to detect whether a dep changes) doesn’t update if you change sources
