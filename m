From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-pdlib-1.1.0/lib/php/extensions/pdlib.so: undefined symbol: cblas_strsm when nextcloud-occ is used
Date: Sun, 04 Aug 2024 07:05:10 +0000
Message-ID: <318913.c2267376917@nixpkgs.nixlore.dev>
In-Reply-To: <318913@nixpkgs.nixlore.dev>
References: <318913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318913#issuecomment-2267376917
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know whether this information helps at all, but for me this problem started only after upgrading to nixos 24.05 (I am however not sure whether in the same upgrade I did upgrade facerecognition itself).
As the only change in nixos directly obvious to me to the nextcloud setup itself was a change in the default php version, I also checked whether downgrading only php helps (which it does not).
Also manually setting the LD_LIBRARY_PATH in the phpEnv did not seem to help either (but it might not be the best place to override libraries anyway).
