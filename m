From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Suppress spammy warnings
Date: Mon, 13 Nov 2023 02:21:23 +0000
Message-ID: <266995.c1807378907@nixpkgs.nixlore.dev>
In-Reply-To: <266995@nixpkgs.nixlore.dev>
References: <266995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266995#issuecomment-1807378907
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be a good idea to add a comment explaining why the flags were added.

~~The comment is in the commit message. @mweinelt keyed me in on why this is better than adding it to the derivation.~~
Edit: On second thought, since I'm rebasing anyway, I'll just add the comment and maybe someone will tell me to remove it or not, I don't know.

> Could you please rebase this on staging-next? The flags there are different for Clang support.

~~I'll try building it on staging-next locally, but if it works the same I don't think there's a reason to rebase here on the PR?~~
Edit: Never mind, I thought you meant clang flags in general. Looks like there's a merge conflict so I will do so.
