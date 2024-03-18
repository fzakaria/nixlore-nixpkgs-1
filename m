From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Mon, 18 Mar 2024 06:19:03 +0000
Message-ID: <293730.c2003010023@nixpkgs.nixlore.dev>
In-Reply-To: <293730@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#issuecomment-2003010023
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on GNOME + X11. Noticed some bugs (items with asterisks are possible to be the intended behaviors):
- Cannot scroll using Wacom tablet (driver: xf86-input-wacom). This a bug of all Qt apps. However scrolling works in the image view window (it can zoom the picture), pretty curious. It also works in the in-built browser.
- Cannot resize image view window.
- \* Cannot change the keyboard shortcut for screenshots.
- Command line reports `/usr/bin/lsblk` not found. I don't know why WeChat wants to use this, but maybe we can write a script that produces dummy outputs in the FHS env in place of `/usr/bin/lsblk`.
- \* There is not any UI response when I click someone's avatar.
- The app cannot detect my speaker and microphone (so voice calling and notification sound don't work). Strangely, the in-built browser can play sound (such as short videos (视频号)).

By the way, ibus works for me.
