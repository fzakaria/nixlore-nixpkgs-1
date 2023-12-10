From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sun, 10 Dec 2023 18:01:40 +0000
Message-ID: <273220.c1849035840@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1849035840
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think adding GitHub information as a required field is a reasonable step to take for maintainers. For better or worse, nixpkgs is hosted on GitHub. Insisting on an exception to allow for maintainers to not use the actively preferred platform puts increased effort on others in the project and requires those exceptions to be codified in supporting tooling.
>

The Nix* ecosystem already works by codifying its originally decentralized nature in supporting tooling (see e.g. nixos-discourse bridging two platforms https://github.com/NixOS/nixpkgs/issues/250245#issuecomment-1685105945). This is something that made it immediately attractive for me considering that it creates a superior starting point for Nix* to avoid vendor lockin threats. The logical consequence is that, now that I'm aware of some issues some developers have with year-long proven status quo of having optional github fields, was that I offer helping on the supporting tooling: https://github.com/NixOS/ofborg/issues/663

So I can't help but wondering why it's so important to quickly punch through an effort to exclude developers, instead of working together to technically solve the platform heterogenity issues. So quickly that the initiators don't even can afford to make this a proper RFC and have also input from the part of the Nix* community that resides outside Github.

> As discussed, there are other avenues for contributing, but I would expect these to be the exception not the norm. I would not consider someone using one of these avenues to be a maintainer, as that comes with an additional level of responsibility. That responsibility includes being available to be notified directly through the platform and by automated tools.
>

This "responsibility" can easily become a gamble because no one of us can claim having enough control over Github to achieve the same reliability that is possible with a platform where you can choose your hoster or even self-host. As stated above, and confirmed by another user, Github has its limits when it comes to reliability. And this doesn't even take into account the political component.

While I don't mind having casual communication running over Github as long as I keep my account, I don't feel comfortable with my maintainer profile being linked to that account in a way where Github deficiencies would be counted as my personal failure as a maintainer.

> I don't wish to exclude anyone from contributing, but this is an open source project driven mostly by volunteers and we need to draw lines somewhere. In this case, since nixpkgs is a project hosted on GitHub then maintainers should be required to have a GitHub account linked.

I don't understand that implied causality. I contributed to different projects on Github, but none of them required to link the account in the way that this PR would require.
