From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: kup from kf5 to kf6
Date: Wed, 10 Jul 2024 12:20:58 +0000
Message-ID: <300048.c2220370755@nixpkgs.nixlore.dev>
In-Reply-To: <300048@nixpkgs.nixlore.dev>
References: <300048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300048#issuecomment-2220370755
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have startet trying to build kup for plasma 6, but two dependencies are still missing in kdePackages:
`kdePackages.kinit` and `kdePackages.plasma-framework`
And I think that the current kup version mussed be moved to `libsForQt5.kup` and the new should become `kdePackages.kup`. Am I right?`

Maybe one of the KDE Experts can build these missing dependencies as I am not smart enough to do this: :sweat_smile: 

KDE Experts:
@PhilippWoelfel 
@K900
