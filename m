From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcaselector: add missing wrapGAppsHook
Date: Thu, 13 Jun 2024 16:12:24 +0000
Message-ID: <280536.c2166126868@nixpkgs.nixlore.dev>
In-Reply-To: <280536@nixpkgs.nixlore.dev>
References: <280536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280536#issuecomment-2166126868
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks I got it. This is something that has not received enough attention, that is, when exactly `gappsWrapperArgs` should appear. `gappsWrapperArgs` should be complete in the fixupPhase, but not before. This is really confusing.

Of course, I still don't think double wrapping should be an acceptable solution, considering how bloated and clumsy it is.

I will try to revisit this issue tomorrow night, because I have an exam tomorrow evening and I am preparing for it.
