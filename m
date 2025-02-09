From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sun, 09 Feb 2025 09:51:51 +0000
Message-ID: <355847.c2646152990@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2646152990
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can anyone help me please understand [this eval error](https://github.com/NixOS/nixpkgs/actions/runs/13220072711/job/36904111878?pr=380485):
> 
> I think this is just GHA being very flaky lately. Sometimes jobs fail for no reason and work fine when you restart them... Not sure what the root cause is.

I restarted it and it failed exactly the same way... After a rebase and force push it got fixed. Could it be it was due to an eval error that was present in branch `master` from which my PR's branch descended?
