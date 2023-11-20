From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-misc: replace ILP64 libs with LP64
Date: Mon, 20 Nov 2023 20:14:05 +0000
Message-ID: <268698.c1819734073@nixpkgs.nixlore.dev>
In-Reply-To: <268698@nixpkgs.nixlore.dev>
References: <268698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268698#issuecomment-1819734073
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i added version information in `postPatch` as the build was trying to extract it from git. verified `skmisc.__version__` is `0.3.0`
