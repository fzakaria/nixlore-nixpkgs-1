From: "HimbeersaftLP" <HimbeersaftLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape: SIGPIPE / coredump when copying a shape
Date: Mon, 10 Mar 2025 13:40:05 +0000
Message-ID: <384803.c2710634452@nixpkgs.nixlore.dev>
In-Reply-To: <384803@nixpkgs.nixlore.dev>
References: <384803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384803#issuecomment-2710634452
X-GitHub-Login: HimbeersaftLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rien Sorry, you're right, I didn't see that part in the Inkscape issue.
I have crashes with the same log output as you and resetting the Inkscape settings didn't fix it either (I thought it worked at first, but it started crashing again soon after).
What actually managed to stop it from crashing was switching Inkscape from Wayland to X11 by launching it as `GDK_BACKEND=x11 inkscape`, but of course that is not really a fix of the underlying problem...
