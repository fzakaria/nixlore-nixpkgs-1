From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: re-enable wayland
Date: Fri, 15 Dec 2023 11:01:38 +0000
Message-ID: <272102.c1857690238@nixpkgs.nixlore.dev>
In-Reply-To: <272102@nixpkgs.nixlore.dev>
References: <272102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272102#issuecomment-1857690238
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`signal-desktop` version 6.42.0 [vendors electron version 27](https://github.com/signalapp/Signal-Desktop/commit/ceb1564e6b6709b60be3081f6d68226868132595) which indeed [seems to fix this](https://github.com/signalapp/Signal-Desktop/issues/6247#issuecomment-1857629571).

I tested this version on sway (wayland) with the changes in this PR and can confirm it no longer needs workarounds (floating) to start without crashing.

https://github.com/signalapp/Signal-Desktop/releases/tag/v6.42.0
