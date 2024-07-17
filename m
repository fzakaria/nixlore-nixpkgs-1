From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fontforge with Python 3.9
Date: Wed, 17 Jul 2024 12:18:41 +0000
Message-ID: <327819.c2233185237@nixpkgs.nixlore.dev>
In-Reply-To: <327819@nixpkgs.nixlore.dev>
References: <327819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327819#issuecomment-2233185237
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible that you have the Monoid font installed manually? I can't find any other reference to it in Nixpkgs.
> 
> I'll likely have to restrict Fontforge to not build with Python 3.9, which is just going to break that font and similar packages.

This insight is great! How you were able to estimate that the installation of monoid might the problem here?

I was stuck since weeks to not be able to upgrade on flake based rolling release against unstable, since everytime i failed in the python312Packages.fontforge package to build. Removing monoid from requested fonts did solve the topic here, thanks a lot!
