From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmtrans: init at 1.2, libbassmidi: init at 2.4.15.3
Date: Wed, 31 Jul 2024 07:13:49 +0000
Message-ID: <321129.c2259833513@nixpkgs.nixlore.dev>
In-Reply-To: <321129@nixpkgs.nixlore.dev>
References: <321129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321129#issuecomment-2259833513
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... it's quite interesting to me that it's `stdenv.isAarch64` but `stdenv.*hostPlatform*.isUnix`. Oh well, fixing
