From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Merge "master-with-treewide-nixfmt" into haskell-updates
Date: Sat, 05 Apr 2025 11:37:07 +0000
Message-ID: <395864.c2780676236@nixpkgs.nixlore.dev>
In-Reply-To: <395864@nixpkgs.nixlore.dev>
References: <395864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395864#issuecomment-2780676236
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this. This looks like an adequate solution. The one alternative I see would be to independently reformat all files the haskell-updates branch has changed compared to master/staging in an actual commit and then merge. This could have the upside that the merge commit is smaller. As things stand, it is quite an arduous task reviewing the merge commit 2248aee58984c3378eaa093cfce29fed2f349b9e. From a technical perspective, I'd agree that the merge driver is the better solution.
