From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug: `xdg.portal.config.sway.default` should be list
Date: Tue, 29 Oct 2024 22:06:27 +0000
Message-ID: <352188.c2445416305@nixpkgs.nixlore.dev>
In-Reply-To: <352188@nixpkgs.nixlore.dev>
References: <352188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352188#issuecomment-2445416305
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@midirhee12 Is there any error you are seeing? I'm typing this from sway with the change in the PR you linked and screensharing, camera and FF idle inhibit all work as expected. What functionality is missing for you? `lib.mkForce` is your friend btw.
