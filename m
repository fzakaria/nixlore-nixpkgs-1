From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Fri, 23 May 2025 09:16:17 +0000
Message-ID: <327982.c2903811147@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2903811147
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope this could be relevant here and helpful in order to make this issue a bit more productive again:
> 
> My question is: who can we reach out to in order to make the final decision whether or not zen browser will be included in nixpkgs at all? Is it the SC? Is it a committer vote? Is it a contributor vote? I've seen a lot of discourse in this PR, but I think it boils down to (from what I've read, please correct me if I'm wrong):

there is no one to reach out, but still today it breaks gecko security policy outlined in the [contributors readme](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package) and also multiple maintainers in pr #363992 multiple maintainers including me have said wait till stable because this still occurs and it's still developing folders for example so as nixpkgs maintainers I feel "its not considered stable enough".

> 
>     * Zen browser is a nice firefox fork, which many (600+) people would like to see in nixpkgs

Yes but read the comment below.

>     * Zen browser tends to be vulnerable and lagging behind upstream mozilla critical security patches
> 
>     * It is still in beta
> 
>     * It has just one maintainer
> 
>     * Another browser fork is a big burden for Hydra
> 
>     * It is trivial for a NixOS user to install as appimage/flatpak when the system is configured to do so
> 
> To be fair, it seems like they've "recovered" from the problem, and [released a build based on FF 138.0.4](https://github.com/zen-browser/desktop/releases/tag/1.12.6b) just 3 days after the security advisory came in. If that can be kept up (without doing another vulnerable revert) the second point in the list here should count as "dealt with" IMHO.

Sadly we are still unsure if zen browser has recovered the problem because this still happens oftenly vand still recently [example form @mweinelt here](https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2847566449)


also for people who are bumping please do not bump there is 60+ people following this issue and it all sends 60+ notifications to their github, If this keeps happening I might speak to the moderation team to lock this issue as it's not "productive" to getting zen browser on nixpkgs it's just pure impatience.
