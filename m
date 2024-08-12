From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPgrxExtension: avoid empty RUSTFLAGS
Date: Mon, 12 Aug 2024 11:10:51 +0000
Message-ID: <333982.c2283683161@nixpkgs.nixlore.dev>
In-Reply-To: <333982@nixpkgs.nixlore.dev>
References: <333982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333982#issuecomment-2283683161
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could do a RUSTFLAGS="$RUSTFLAGS...." if you wanted. Addiyionaly, im happy to run a nixpkgs-rewiew on my old intel darwin if you want to try that change
