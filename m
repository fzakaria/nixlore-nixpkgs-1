From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-pdlib-1.1.0/lib/php/extensions/pdlib.so: undefined symbol: cblas_strsm when nextcloud-occ is used
Date: Mon, 28 Oct 2024 14:36:13 +0000
Message-ID: <318913.c2441770380@nixpkgs.nixlore.dev>
In-Reply-To: <318913@nixpkgs.nixlore.dev>
References: <318913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318913#issuecomment-2441770380
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to bisect, I didn't get the exact commit. But probably this was fixed in 3a8211a3aeef.
