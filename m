From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.libc: break into many small derivations
Date: Wed, 27 Nov 2024 07:41:38 +0000
Message-ID: <359190.c2503129000@nixpkgs.nixlore.dev>
In-Reply-To: <359190@nixpkgs.nixlore.dev>
References: <359190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359190#issuecomment-2503129000
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debooted. This entailed adding some more patches to make the makefiles work as expected in both cases (mostly related to installing with chown). I had to merge this with a different patch that touched the same file for a different reason, so the diff looks a little funky.
