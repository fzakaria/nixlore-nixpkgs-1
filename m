From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: js8call: hamlib issues
Date: Mon, 06 Nov 2023 00:01:45 +0000
Message-ID: <265747.c1793889961@nixpkgs.nixlore.dev>
In-Reply-To: <265747@nixpkgs.nixlore.dev>
References: <265747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265747#issuecomment-1793889961
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, js8call does not build with hamlib 4. That would need to be resolved upstream. However, I have not personally experienced issues using Hamlib NET rigctl from js8call to talk to hamlib 4.

I'm not sure that's entirely accurate... doesn't the source fetch the latest source from git for hamlib?

https://bitbucket.org/widefido/js8call/src/24677a00343c2f3cc53f6762466a4b11893094f8/INSTALL#lines-11

The odd wsjtx installer fetches the fork for hamlib 3 with the patches for wsjtx hamlib patches.
https://bitbucket.org/widefido/js8call/src/24677a00343c2f3cc53f6762466a4b11893094f8/INSTALL-WSJTX?at=js8call#lines-68
