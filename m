From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftrace: fix regressions with 0.20.4
Date: Sun, 23 Jun 2024 02:58:01 +0000
Message-ID: <319836.c2184405937@nixpkgs.nixlore.dev>
In-Reply-To: <319836@nixpkgs.nixlore.dev>
References: <319836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319836#issuecomment-2184405937
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe clean up the patch filenames a bit.
> 
> Got something in mind? The filenames come straight out of "git format-patch" (with numbers reset to 1 as half of these are going away in the 0.21.0 upgrade follow-up) as it's the kind of names I'm used to, but if you have a preference I'm open to anything

It's not too important, I was just thinking of keeping the git repo tidy. If the patches were going to hang around for a while, I would remove the numbers (`git format-patch -N`) and even further shorten the resulting filenames. No need to change anything. Someone should merge this.
