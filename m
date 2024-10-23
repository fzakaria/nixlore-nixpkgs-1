From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angular-language-server: init at 18.2.0
Date: Wed, 23 Oct 2024 13:55:43 +0000
Message-ID: <350257.c2432290612@nixpkgs.nixlore.dev>
In-Reply-To: <350257@nixpkgs.nixlore.dev>
References: <350257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350257#issuecomment-2432290612
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have put this because there are already some packages with the -bin suffix in nixpkgs, e.g. vlc-bin, vault-bin and all the prebuilt jdks-bins.
> 
> If there is no source variant for those, the suffix there should also go.
> 
> > Do we have another naming convention to differentiate binary builds from source builds for the same package?
> 
> yes, set meta.sourceProvenance. We don't name pacakages differently because we usually do not want both variants even. Why have a binary package if there is a source one? There are only very little exceptions.

@SuperSandro2000 I dropped the -bin suffix and added the meta.sourceProvenance attribute. Thank you, I learnt something new 👍 .
