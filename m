From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.3.1.5673 -> 6.2.11.5069 (x86_64-linux only)
Date: Tue, 14 Jan 2025 15:34:19 +0000
Message-ID: <372511.c2590263408@nixpkgs.nixlore.dev>
In-Reply-To: <372511@nixpkgs.nixlore.dev>
References: <372511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372511#issuecomment-2590263408
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to merge an upgrade if the OOM issue is root caused and worked around.

I suspect that looking at the flatpak and reverse engineering the set of file locations and libraries to use will resolve it. If you have the time, attention, and talent to investigate the matter, you'd be doing a service to all users of this package.

Until then, we can't upgrade past this point inside nixpkgs.
