From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lze: 0.7.5 -> 0.7.9
Date: Sat, 08 Feb 2025 11:09:49 +0000
Message-ID: <380273.c2644982621@nixpkgs.nixlore.dev>
In-Reply-To: <380273@nixpkgs.nixlore.dev>
References: <380273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380273#issuecomment-2644982621
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah so about that whole "it will be literally months" thing.
> 
> I stumbled into a bug that affects both `lze` and `lz.n` and thus was proven wrong.
> 
> At this point I think I jinxed it.
> 
> @GaetanLepage I feel bad bothering you again but, I have one more.

Don't worry, you are not bothering me at all.
There are way heavier packages that get updated as often as this.



> And a question. How do I find who has merge bits for specific areas of nixpkgs so I can know who to page?
> 
> I dont want to keep having to pick on just you if I end up finding another problem or something.

There is no granular commit bit, it's all or nothing.

What you can actually do is to run [nixpkgs-review](https://github.com/Mic92/nixpkgs-review) on your PRs.

Anyway, you don't have to be sorry, bumping your package is perfectly fine and you can do it every day if you feel like it ;)
