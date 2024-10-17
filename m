From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 - Feature Freeze & Release Blockers
Date: Thu, 17 Oct 2024 16:16:35 +0000
Message-ID: <344920.c2419972477@nixpkgs.nixlore.dev>
In-Reply-To: <344920@nixpkgs.nixlore.dev>
References: <344920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344920#issuecomment-2419972477
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Plasma 6.2 is good to go on master now, and given how long the staging cycle was, we also squeezed in Qt 6.8, which seems to be fine so far, and a big improvement on 6.7 in terms of Wayland stability. I think this was the right call after all.

This broke packages relying on pyqt6, we have a interim-solution in master now but it could break any day since the package url isn't stable. If possible we should wait for a release of pyqt6 that is compatible and package that.
