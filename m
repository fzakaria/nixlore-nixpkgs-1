From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] electron: fix build
Date: Tue, 11 Jun 2024 19:27:00 +0000
Message-ID: <318857.c2161462390@nixpkgs.nixlore.dev>
In-Reply-To: <318857@nixpkgs.nixlore.dev>
References: <318857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318857#issuecomment-2161462390
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`electron_27` and `electron_28` are based on `chromium` `M118` and `M120` respectively.
Those won't build with `clang_18` unless we backport something like https://webrtc-review.googlesource.com/c/src/+/332240 to them.

Can do the backporting, if you want me to.

That should unblock it.

But please be aware that `electron_27` is EOL since 2024-04-16, and `electron_28` since \*checks calendar\* today (2024-06-11).

Edit: see https://www.electronjs.org/docs/latest/tutorial/electron-timelines#timeline
