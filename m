From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: expose script as top level package
Date: Sat, 07 Sep 2024 19:36:41 +0000
Message-ID: <340162.c2336415944@nixpkgs.nixlore.dev>
In-Reply-To: <340162@nixpkgs.nixlore.dev>
References: <340162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340162#issuecomment-2336415944
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd that it doesn't rebuild anything, borgo claims >11 darwin rebuilds 🤔 
But if it really does cause no rebuilds then it should be ok to merge since the rebuilds should be on the linux side anyway
