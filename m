From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-gcc-version: 12 -> 13 if stdenv.isDarwin
Date: Mon, 25 Mar 2024 14:41:29 +0000
Message-ID: <284165.c2018161788@nixpkgs.nixlore.dev>
In-Reply-To: <284165@nixpkgs.nixlore.dev>
References: <284165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284165#issuecomment-2018161788
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce any failures with a red cross except for `python311Packages.moto`, `python311Packages.softlayer` and `welle-io`, which seems either flaky or failing on master.

@vcunat Is the new failures count (994) okay or should the failing jobs be re-run to reduce it?
