From: "kilesduli" <kilesduli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0 -> 2.0.0-unstable-2024-09-29
Date: Mon, 30 Sep 2024 15:07:53 +0000
Message-ID: <283813.c2383476811@nixpkgs.nixlore.dev>
In-Reply-To: <283813@nixpkgs.nixlore.dev>
References: <283813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283813#issuecomment-2383476811
X-GitHub-Login: kilesduli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @stephen-huan I just tested [36cff8](https://github.com/ahrm/sioyek/commit/36cff8dbec4bebdab441c21d4128e01fb89b4237), and it resolved my issue. However, I found new problem. When scrolling through the table of contents by press , the scrolling is not smooth and frames will drop. Additionally, after clicking on a section to jump to it, the screen freezes, and I have to scroll with the mouse wheel to unfreeze.
> > For me I would prefer to update.
> 
> > I'm not sure which version I was on (it was the `developement` branch version sometime this past month), but there was a noticeable performance regression on scrolling (the document would not be loaded after scrolling, and would take time to load after being brought into view, which significantly disrupted the reading experience for me).
> 
> Hmm, there seems to be a tension here. @xyven1 does your regression still happen on latest development ([965499f](https://github.com/ahrm/sioyek/commit/965499f0acbb1faf4b443b6bca30e7078f944b52))? If so you two can try to find something in the middle, I haven't noticed any problems personally.

I am also on commit [ae733e9](https://github.com/ahrm/sioyek/commit/ae733e927a4bddc49abe81b96a1d96361736ea52), which is the latest commit from three days ago. The problem I just discovered has not been encountered in this commit.
