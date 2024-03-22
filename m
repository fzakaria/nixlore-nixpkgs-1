From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python311Packages.wandb` build failure on x86_64-linux as of `a6a71ed2`
Date: Fri, 22 Mar 2024 17:07:04 +0000
Message-ID: <297949.c2015531224@nixpkgs.nixlore.dev>
In-Reply-To: <297949@nixpkgs.nixlore.dev>
References: <297949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297949#issuecomment-2015531224
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt This was caused by your commit 5c050686ff6c1754700028d6ab393393c2728991. Could you please revert 5c050686ff6c1754700028d6ab393393c2728991 or push a fix?
