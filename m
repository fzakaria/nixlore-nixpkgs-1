From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua: 0.13.0 -> 0.14.0-dev.5
Date: Tue, 03 Dec 2024 14:17:18 +0000
Message-ID: <361273.r2475820644@nixpkgs.nixlore.dev>
In-Reply-To: <361273@nixpkgs.nixlore.dev>
References: <361273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361273#pullrequestreview-2475820644
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> While I agree that the new features are useful, the `-dev` versions are coming out so fast that by the time it gets cached on master a new version is already out. Also, many new symbols added in a `-dev` version get removed by the time there's a stable version.
> 
> My personal opinion is that you should just override your local uiua version until a stable release.
> 
> I probably won't merge it, but I won't stop others from deciding to do it, though.

I agree, this shouldn't be merged, but if someone wanted to make an `uiua-unstable` package I'd probably support it, as long as we always have a stable version.
