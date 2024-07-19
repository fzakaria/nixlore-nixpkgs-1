From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Fri, 19 Jul 2024 14:13:47 +0000
Message-ID: <324693.c2239277932@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2239277932
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed your assignment to this PR because you are not reviewing your own PR.

I'm not a good reviewer for this PR, because Xen is not in my knowledge area.

Still, I can provide basic/general feedback, to speed things up for when the right reviewer shows up. To advance possible objections. Like, I'd have used `nixfmt` and done `by-name` migration. (In a separate commit.)

I did have a look into proposed code. And I don't see a problem in it itself. Again, I don't know Xen specifics. I mean, package-wise. For specific Xen review, I suggest you to add other reviewers, for that, check git history and try people that have touched the files. In case you can't find reviewers, I think, we should go forward still.

Package quality is a consequence of maintainers. Ecosystems start small and grow as it gets polishment, then new maintainers show up to carry on the good deeds.

On security, having active maintainers (again) is the critical part. Building, having patches merged, is the easy part. 
Individuals can cherry-pick fixes to a fork/overlay if urgently necessary. But there is no workaround to building, building will happen anyway. Individuals or a specific group of maintainers interested in a topic can receive heads up on matters.

I think, the feel you have is that there aren't many active Xen maintainers atm. And you are certainly one, but then, where are your peers to review your Xen proposals? So your reviews lag and you don't get specific feedback. (That's a negative feedback loop.)

I have a good experience [maintaining K3s](https://github.com/NixOS/nixpkgs/blob/388ed3c7497249977c9d774f025b4920996e08fd/pkgs/applications/networking/cluster/k3s/docs/ONBOARDING_MAINTAINER.md) here. At first, it was only a single maintainer (euank), and now there are 6 active maintainers. As the package/project got investment, there is a positive feedback loop. I hope you are able to reverse the Xen trend here. You may be rekindling a trend here.
