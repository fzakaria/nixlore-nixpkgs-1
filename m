From: "adob" <adob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtspeech: unable to located text-to-speech plugins
Date: Thu, 07 Mar 2024 02:47:58 +0000
Message-ID: <293701.c1982239397@nixpkgs.nixlore.dev>
In-Reply-To: <293701@nixpkgs.nixlore.dev>
References: <293701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293701#issuecomment-1982239397
X-GitHub-Login: adob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. This does work. Thank you for the tip.

> > I'm not sure how to integrate wrapQtAppsHook into the workflow.
> 
> Two things. Add `qt6.wrapQtAppsHook` to the `nix-shell` invocation, e.g. `nix-shell -p qt6.qtbase qt6.qtspeech qt6.wrapQtAppsHook`. And after building your application, run `wrapQtApp basic_example` before running it.

If this is all working as expected I guess we can close this bug out.
