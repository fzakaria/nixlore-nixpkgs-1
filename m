From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-fonts: correct typos in descriptions
Date: Sat, 07 Dec 2024 16:39:14 +0000
Message-ID: <361818.c2525239705@nixpkgs.nixlore.dev>
In-Reply-To: <361818@nixpkgs.nixlore.dev>
References: <361818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361818#issuecomment-2525239705
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try this:
> 
> ```
> def slicedict(d, ks):
>     return {k: html.unescape(d[k]) for k in ks}
> ```
> 
> Make sure to import `html`

That's sorted it, thanks. 

Ready for merge imo
