From: "poly2it" <poly2it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: Unable to initialise group call
Date: Sat, 14 Jun 2025 17:18:10 +0000
Message-ID: <412646.c2972891840@nixpkgs.nixlore.dev>
In-Reply-To: <412646@nixpkgs.nixlore.dev>
References: <412646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412646#issuecomment-2972891840
X-GitHub-Login: poly2it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `signal-desktop-bin` doesn't seem to be able to load my data.
> 
> That's weird, it's currently at a newer version so it should load fine. Could you try backing up your data and check if the problem still occurs when starting fresh?

I think this issue might occur if you do not give signal permission to use the camera. I do not have any camera device on my desktop though, which is a bit weird, so this is probably a bug.
