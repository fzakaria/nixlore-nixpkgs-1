From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi could not find the Qt platform plugin "xcb" in ""
Date: Sat, 21 Sep 2024 22:40:11 +0000
Message-ID: <309056.c2365344270@nixpkgs.nixlore.dev>
In-Reply-To: <309056@nixpkgs.nixlore.dev>
References: <309056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309056#issuecomment-2365344270
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the response, I wasn't aware of that issue and had no idea how deep this problem really is.
> 
> I was almost about to send a PR adding in `qt5.wrapQtAppsHook` but now I guess I shouldn't. Although I'm happy I got it running locally with the wrapping.

Can you please elaborate? I'm having this issue now, but with `qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""`.
