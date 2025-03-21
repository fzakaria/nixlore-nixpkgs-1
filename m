From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.hypothesis: remove enum34
Date: Fri, 21 Mar 2025 15:36:57 +0000
Message-ID: <389263.c2743747101@nixpkgs.nixlore.dev>
In-Reply-To: <389263@nixpkgs.nixlore.dev>
References: <389263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389263#issuecomment-2743747101
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR cannot be reverted, enum34 is gone: #387576

I see... I didn't notice because it's in staging and hasn't hit master yet, but now I see that it's only a matter of time... Thanks for the information.

> I'm currently doing my best to remove every mention of it that I can find. Especially now that Gimp3 has been released, the reasons to keep anything from Python2 still around are far and few between.

This should be preferred if there is a viable replacement; however, the gimp [resynthesizer](https://github.com/bootchk/resynthesizer) plugin currently only builds with python2 & gimp2. The gimp3 replacement is still a work in progress, so no replacement viable for the time being.

In any case, I can work with a local fork for now.
