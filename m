From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase-tools: enable building on node 22
Date: Sat, 04 Jan 2025 01:24:52 +0000
Message-ID: <370752.c2569986987@nixpkgs.nixlore.dev>
In-Reply-To: <370752@nixpkgs.nixlore.dev>
References: <370752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370752#issuecomment-2569986987
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran an experiment: what would happen if I tried to regenerate the shrinkwrap file? It turns out that doens't work -- there are multiple compilation errors. So a `npm update nan` against the shrinkwrap would work. 

Would you prefer that I remove the override from the patch? (We'll see which direction the upstream wants to do also.)
