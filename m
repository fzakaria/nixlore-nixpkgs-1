From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Mon, 27 Jan 2025 06:39:11 +0000
Message-ID: <376344.c2614951961@nixpkgs.nixlore.dev>
In-Reply-To: <376344@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#issuecomment-2614951961
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I managed to:
> 
>     * add changelog to meta informations
> 
>     * remove the test disabling
> 
>     * (hopefully) squash commits
> 
> 
> Sorry it took me so long. For that reason I'm hesitating volunteering to maintain the package. Let me train a little bit more :).

Thanks. It looks great. In general, one should not merge the master branch into the feature branch (creating the merge commit), but instead rebase onto the master branch. This would result in a single commit built atop the newest commit on the master branch.
