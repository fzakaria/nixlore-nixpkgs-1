From: "waldman" <waldman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mouse-actions
Date: Tue, 07 Nov 2023 16:06:07 +0000
Message-ID: <264904.c1799038455@nixpkgs.nixlore.dev>
In-Reply-To: <264904@nixpkgs.nixlore.dev>
References: <264904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264904#issuecomment-1799038455
X-GitHub-Login: waldman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the "Mouse Gestures" functionality A LOT for tab management on my browsers:
- Press 2 Button+Drag to the right => Next Tab (Ctrl+Tab)
- Press 2 Button+Drag to the left => Previous Tab (Shift+Ctrl+Tab)
- Press 2 Button+Drag down => Close Tab (Ctrl+w)
- Press 2 Button+Drag up => Reload Tab (Ctrl+r)

Problem is that I believe on this app is almost impossible to craft the settings above on the configuration file without the GUI.

I used `easystroke` - https://github.com/thjaeger/easystroke - for this for almost 10 years but now it's deprecated in favor of `mouse-actions`, so I don't have a working config... =(
