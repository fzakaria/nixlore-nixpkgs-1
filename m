From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop.tg_owt: 0-unstable-2024-08-04 -> 0-unstable-2024-10-28
Date: Sun, 03 Nov 2024 13:11:05 +0000
Message-ID: <353220.c2453423209@nixpkgs.nixlore.dev>
In-Reply-To: <353220@nixpkgs.nixlore.dev>
References: <353220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353220#issuecomment-2453423209
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be problematic due to ffmpeg... I just wanted to move the fetchpatch so it won't be needed to do for future updates backports from unstable to 24.11 (which I guess you will do?)
