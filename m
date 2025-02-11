From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Tue, 11 Feb 2025 12:33:23 +0000
Message-ID: <355847.c2650689379@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2650689379
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > After a rebase and force push it got fixed.
> 
> For me "Rerun all jobs" seems to work. Could it be that one of the previous jobs fail to upload some artifact?

See https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2646173357.

If there is enough time between the first run and your re-run, GHA will already have created a new temporary merge commit - so this can fix it as well.
