From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various VSCode / VSCodium extension themes
Date: Fri, 19 Jan 2024 20:52:37 +0000
Message-ID: <280941.c1901098340@nixpkgs.nixlore.dev>
In-Reply-To: <280941@nixpkgs.nixlore.dev>
References: <280941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280941#issuecomment-1901098340
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Which maintainership changes? All the extensions that @D3vil0p3r is trying to introduce are new, nothing else is being modified.
> > 
> > 
> > Sorry, the wording is a bit inaccurate. I meant the parts of the diff containing `maintainers = with maintainers; [ d3vil0per ]`
> 
> I still don't get it. That means that this PR is supposed to contain 10 commits? 5 for adding the 5 new extensions, and 5 for changing the maintainership ?!

No. In practice before @h7x4 suggestions, I didn't insert `maintainers` attribute. So he suggested to add them for each one of the VSCode theme code and these new changes should be "put" each one with the related vscode theme commit. At the end we will have 5 commits.
