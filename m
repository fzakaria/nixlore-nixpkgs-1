From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Mon, 21 Apr 2025 21:42:05 +0000
Message-ID: <400417.c2819562064@nixpkgs.nixlore.dev>
In-Reply-To: <400417@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#issuecomment-2819562064
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, thanks for the info I was unaware of these edge cases with git, I also didn't fully checked the issue this PR closes so that's on me, overall it looks good though it still needs imho some more spacing between different blocks, so the package definition has better readability for newcomers that may want to also help out maintaining this package.
you should also check about this https://github.com/NixOS/nixpkgs/actions/runs/14581784047/job/40899857035?pr=400417
looks like it's complaining on some trailing whitespaces, not totally sure if you could either try to remove that "white space" or just use a short one line description
