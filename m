From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zip: fix build with GCC 14
Date: Mon, 25 Nov 2024 19:33:29 +0000
Message-ID: <359020.c2498870553@nixpkgs.nixlore.dev>
In-Reply-To: <359020@nixpkgs.nixlore.dev>
References: <359020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359020#issuecomment-2498870553
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure I feel good about this – if it’s GCC 14 miscompiling the code then we’re in trouble and can expect other issues throughout the tree. OTOH if it’s UB in `zip` then pinning an old compiler doesn’t seem very sustainable. But maybe it’s the best solution for now…
