From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: 4.14.8 -> 4.14.9
Date: Wed, 24 Jan 2024 19:40:41 +0000
Message-ID: <282126.c1908799215@nixpkgs.nixlore.dev>
In-Reply-To: <282126@nixpkgs.nixlore.dev>
References: <282126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282126#issuecomment-1908799215
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is a backport to nixos-23.11 planned for the latest telegram-desktop updates?

Currently on nixos-23.11 I'm seeing that some channels don't show that they have new messages until I actually open them (then after some seconds I see the new messages appearing in the channel).  However, the count on the badge of the unread folder seems to be updated properly (but the folder also does not show all channels which have new messages).  Not sure whether this is because of some bugs in the older telegram-desktop version, or because of some general telegram-desktop bug (the Android version connected to the same WiFi router shows new messages without any problems).
