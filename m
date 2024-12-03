From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] julia_110{,-bin}: 1.10.4 -> 1.10.8
Date: Tue, 03 Dec 2024 23:15:11 +0000
Message-ID: <361201.c2515777488@nixpkgs.nixlore.dev>
In-Reply-To: <361201@nixpkgs.nixlore.dev>
References: <361201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361201#issuecomment-2515777488
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely another openblas bug, I used to hit these on specific cpu models without avx, it went into a broken code path causing incorrect floating point calculations.
