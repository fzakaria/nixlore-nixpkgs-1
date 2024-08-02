From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] showtime: init at 46.3
Date: Fri, 02 Aug 2024 11:49:07 +0000
Message-ID: <318197.c2265188451@nixpkgs.nixlore.dev>
In-Reply-To: <318197@nixpkgs.nixlore.dev>
References: <318197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318197#issuecomment-2265188451
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for testing it out! I'll open this for review in that case
> 
> Fair warning though: this appears to be bugged on NVIDIA cards. Haven't been able to play with it much just yet, but it may be something to do with the `gtk4` plugin of `gst-plugins-rs`. I hope we can get some more testing done here

Also have this problem on my notebook with an Nvidia card. Video plays but the video has only one signle color
