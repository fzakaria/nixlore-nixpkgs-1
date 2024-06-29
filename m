From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable CONFIG_BT_HCIUART_BCM
Date: Sat, 29 Jun 2024 17:55:36 +0000
Message-ID: <322964.c2198276622@nixpkgs.nixlore.dev>
In-Reply-To: <322964@nixpkgs.nixlore.dev>
References: <322964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322964#issuecomment-2198276622
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > To avoid to mess-up a re-base, I closed (without further notice / silently) directly the first PR, after the request to re-write the commit message arrived.
> > > Thank you for your (kind) support - and the tip with the staging branch! (Next PR will definitely go there first. But I will RTFM first.)
> > 
> > 
> > I don't know what happened in another PR so forgive me if this was covered but what I'm trying to say is: this PR won't get accepted into master, it should be moved into `staging` , as per the contribution guidelines. It causes too many rebuilds to go into master.
> 
> In general yes, not quite true for kernel changes we merge to master usually. Yes it's 5000 package changes but it's mostly kernel modules, the expensive part is building the kernels of which we don't have too many and the kernel modules after that build relatively quick. So in future you can keep kernel changes on master as it makes things easier to test

Thanks @Mic92 , sorry @paepckehh I wasn't aware of this :)
