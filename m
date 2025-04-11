From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] cosmic-*: update maintainers to COSMIC team
Date: Fri, 11 Apr 2025 07:07:33 +0000
Message-ID: <397791.c2796041160@nixpkgs.nixlore.dev>
In-Reply-To: <397791@nixpkgs.nixlore.dev>
References: <397791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397791#issuecomment-2796041160
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would prefer if those `updateScript` and `libcosmicAppHook` changes were added in their own separate PRs.
> 
> I think adding `updateScript` in this PR is also fine since it won't cause any rebuilds. I will move the other `cosmic-notification` changes since it does. But the rest should be fine.

I'm not talking about rebuilds but about restricting the PR to one actionable item.
