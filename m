From: "secufoe" <secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux/jitterentropy_rng: module doesn't load in stage 1(?)
Date: Sat, 07 Sep 2024 14:52:51 +0000
Message-ID: <274709.c2335337073@nixpkgs.nixlore.dev>
In-Reply-To: <274709@nixpkgs.nixlore.dev>
References: <274709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274709#issuecomment-2335337073
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this patch also fixes the self-test problem and applies to 6.6.48: https://cgit.radix.pro/starfive-tech/linux.git/branches/esmil_starlight/crypto/?op=diff&rev=04597c8dd6c4b55e946fec50dc3b14a5d9d54501
