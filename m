From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPgrxExtension: avoid empty RUSTFLAGS
Date: Mon, 12 Aug 2024 00:56:50 +0000
Message-ID: <333982.c2282963684@nixpkgs.nixlore.dev>
In-Reply-To: <333982@nixpkgs.nixlore.dev>
References: <333982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333982#issuecomment-2282963684
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason we didn't use `+=` here? Or is that just not going to work with darwin?
