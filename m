From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.r8125: 9.013.02 -> 9.014.01
Date: Thu, 05 Dec 2024 04:32:42 +0000
Message-ID: <361615.c2519072535@nixpkgs.nixlore.dev>
In-Reply-To: <361615@nixpkgs.nixlore.dev>
References: <361615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361615#issuecomment-2519072535
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`It builds` as CI did build for the only unbroken kernel. Upstream kernel's `r8169` module has supported RTL8125 for a while so we should prefer that one instead. This can stay broken to discourage normies from using it. I have seen enough customers to enable options they should not enable just because we provided an documentation for some specific niche usage.
