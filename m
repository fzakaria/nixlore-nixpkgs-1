From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rtl-sdr-blog
Date: Thu, 14 Mar 2024 07:11:31 +0000
Message-ID: <279621.c1996707050@nixpkgs.nixlore.dev>
In-Reply-To: <279621@nixpkgs.nixlore.dev>
References: <279621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279621#issuecomment-1996707050
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rtl-sdr-osmocom is packaged and does seem to work with the new v4 dongles (at least better than the default rtl-sdr driver). So does the blog version work even better than the osmocom version? Otherwise, the solution might be to make the osmocom one the default one that other packages build against?
