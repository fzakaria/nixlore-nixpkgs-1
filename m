From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] showtime: init at 46.3
Date: Sun, 21 Jul 2024 22:25:06 +0000
Message-ID: <318197.c2241793860@nixpkgs.nixlore.dev>
In-Reply-To: <318197@nixpkgs.nixlore.dev>
References: <318197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318197#issuecomment-2241793860
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing it out! I'll open this for review in that case

Fair warning though: this appears to be bugged on NVIDIA cards. Haven't been able to play with it much just yet, but it may be something to do with the `gtk4` plugin of `gst-plugins-rs`. I hope we can get some more testing done here
