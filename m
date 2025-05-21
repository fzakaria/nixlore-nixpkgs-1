From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-25.05] pygame{,-ce}: migrate to sdl2-compat; SDL2_classic: drop
Date: Wed, 21 May 2025 18:38:37 +0000
Message-ID: <409503.c2898889379@nixpkgs.nixlore.dev>
In-Reply-To: <409503@nixpkgs.nixlore.dev>
References: <409503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409503#issuecomment-2898889379
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those wondering, I opted to cherry pick all commits needed to drop SDL2_classic* to be able leverage the cherry-pick-check CI action for sanity.
