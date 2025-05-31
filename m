From: "brandishcode" <brandishcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Sat, 31 May 2025 14:30:01 +0000
Message-ID: <410796.c2925258110@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2925258110
X-GitHub-Login: brandishcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Eventually maintainers will provide a fix for in a `stable` version.
> 
> In that case, we can update to that stable version.
> 
> > We leave `unstable` for people who wants to test out latest.
> 
> I think there should be a much stronger justification for having multiple versions of a package than "people might want to test it out". Nixpkgs isn't the best fit for that sort of thing, because package updates can take days or even more than a week to reach channels, so users will rarely actually be testing out the latest version, instead they'll be a bit behind. For that sort of thing it would probably work better to have a flake or something where updates can be rolled out more quickly.

Understood.
Closing this PR.
