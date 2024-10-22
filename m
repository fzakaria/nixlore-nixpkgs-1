From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] factorio_2 + factorio-space-age: init at 2.0.8
Date: Tue, 22 Oct 2024 12:26:20 +0000
Message-ID: <350379.c2429144275@nixpkgs.nixlore.dev>
In-Reply-To: <350379@nixpkgs.nixlore.dev>
References: <350379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350379#issuecomment-2429144275
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > 👀 #350377
> 
> > > 
> 
> > > 
> 
> > > yeah, I just saw that. Inclined to keep this as-is and just backport that as well when it's done, for the sake of simplicity, but can do the additional cherry-picks if someone thinks that's better
> 
> > 
> 
> > As much as I appreciate the effort to backport, please allow me to raise the question if it's worth it at this point. Wube is famous for pumping out fixes almost by the hour, after such big releases. So for the next week or two we might barely be able to keep up with that pace on `master`, let alone hydra delayed merges on the "public" branches. And maintainers of factorio servers based on NixOS 24.05 will be forced to put in some manual effort anyways, to be up to date with Wube's infamous tight fixing pace after such big releases.
> 
> 
> 
> I'm running the game for myself personally and running a server for me and my friends, so I already have to do the necessary work here, so I might as well make PRs for it :)

Fair enough.
