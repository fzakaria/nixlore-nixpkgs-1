From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-insiders: fix downloading correct artifacts
Date: Thu, 30 Jan 2025 05:40:29 +0000
Message-ID: <377798.c2623563966@nixpkgs.nixlore.dev>
In-Reply-To: <377798@nixpkgs.nixlore.dev>
References: <377798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377798#issuecomment-2623563966
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 🤔 See [#197584 (comment)](https://github.com/NixOS/nixpkgs/pull/197584#issuecomment-1289807415) ?
> 
> Yeah this won't be reproducible without internet archive-ing every time.
> 
> And since this is a non free package this won't be cached, meaning a lot of strain will be put on internet archive, and downloads are slower as it is.
> 
> Rapidly updating builds like vscode-insiders, chrome-canary, msedge-dev, are not suitable for Nixpkgs. These mostly become outdated easily and as we have a channel based system, a current update will become outdated by the time it reaches an unstable user.
> 
> Then there's the task of maintaining this whole thing and ensuring regular updates, r-ryantm runs once per week I believe and it doesn't always pick up updates in a timely manner. It will take up human resources to maintain canary builds like these. This was mainly the reason google-chrome-beta, dev, canary get dropped from Nixpkgs.
> 
> These types of apps are way more suitable for a third party flake.

This is what I was thinking while reading the linked discussion and the thread here... I'm not sure why it's in our derivation, at all.
