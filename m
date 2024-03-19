From: "leomeinel" <leomeinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc-locales
Date: Tue, 19 Mar 2024 18:17:10 +0000
Message-ID: <295433.c2007844664@nixpkgs.nixlore.dev>
In-Reply-To: <295433@nixpkgs.nixlore.dev>
References: <295433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295433#issuecomment-2007844664
X-GitHub-Login: leomeinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A rebuild on a system that is quite close to the repo I had linked at the start failed too. The last update on that system was also 3+ months ago.

A fresh install of the same repo on the same system however worked totally fine.

After the fresh install I can rebuild without any issues. Maybe there is some sort of incompatibility caused by an update inbetween now and 3+ months ago. (I was and am still using 23.11 stable)

I have now tested this on x86_64 (bare-metal) and aarch64 (QEMU).
