From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl: 5.40.0 -> 5.40.1; perl538: 5.38.2 -> 5.38.3
Date: Wed, 22 Jan 2025 17:48:09 +0000
Message-ID: <375815.c2607886217@nixpkgs.nixlore.dev>
In-Reply-To: <375815@nixpkgs.nixlore.dev>
References: <375815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375815#issuecomment-2607886217
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, great initiative to update `perl` :)
> 
> Keep in mind that perl bumps also needs to:
> 
> * Bump perl-cross to a version that supports 5.40.1, and test cross builds
> * Bump perl538 as well (although I have a commit pending that removes it, keeping only one perl)
> 
> PS: I'm thinking to look at some housekeeping for `perl` soon, so we could also cherry pick in your commit to the `perl-updates` branch that has its own hydra jobsets and stuff.

I did perl538 update, but I can't test about perl-cross because I have only x86_64 machine.
