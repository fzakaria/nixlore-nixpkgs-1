From: "ehopperdietzel" <ehopperdietzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] louvre: init at 1.1.0-1
Date: Wed, 20 Dec 2023 13:50:20 +0000
Message-ID: <269247.c1864509178@nixpkgs.nixlore.dev>
In-Reply-To: <269247@nixpkgs.nixlore.dev>
References: <269247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269247#issuecomment-1864509178
X-GitHub-Login: ehopperdietzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also how would I test if the package is actually working, I can off-course build it (and it builds fine) but is there some simple way to test functionality?
> 
> Right, I never responded to this, sorry. You can run the demo compositors in bin from the TTY (it doesn't yet support windowed mode, right @ehopperdietzel?)

Yes, currently, it only has the DRM graphic backend, so, as you mentioned, it should be launched from a free session (tty). If you still face issues running it, setting LOUVRE_DEBUG=4 should help you understand what is happening.
