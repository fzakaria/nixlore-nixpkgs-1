From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrome-remote-desktop: init at 120.0.6099.24
Date: Fri, 23 Feb 2024 17:11:25 +0000
Message-ID: <283285.c1961696740@nixpkgs.nixlore.dev>
In-Reply-To: <283285@nixpkgs.nixlore.dev>
References: <283285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283285#issuecomment-1961696740
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

We are in business!
My working config files here: https://github.com/naminx/chrome-remote-desktop

<del>This is for KDE Plasma Wayland or X11. Remote session is always X11.
If your local session is Wayland, you must log out before login remotely, or else you get only a black screen.</del>

<del>I have to use an old version of DEB file because the feature below causes the freezing problem mentioned in my last post.
https://chromium.googlesource.com/chromium/src.git/+/e62d6034c94a1d5e0677e9405b9192eb27243d62</del>

<del>To make CRD work like it does on Windows, I tried to follow this guide, but could not make it work:
https://github.com/BromTeque/Google_Chrome_Remote_Desktop_Persisten
I am clueless on the error message "Xvfb: _XSERVTransSocketUNIXCreateListener: ...SocketCreateListener() failed"</del>

Update 27 Feb:
I have ironed out all issues except Wayland and audio matters. Now it works for KDE/X11 and GNOME/X11.
When You login remotely, you have the same screen as you see on local display, like it is on Windows.
I think it is ready for review.
