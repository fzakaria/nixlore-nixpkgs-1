From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] linux_xanmod, linux_xanmod_latest: 2025-01-11
Date: Sun, 12 Jan 2025 19:11:49 +0000
Message-ID: <373154.c2585883523@nixpkgs.nixlore.dev>
In-Reply-To: <373154@nixpkgs.nixlore.dev>
References: <373154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373154#issuecomment-2585883523
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to be the issue that was causing 6.6.71.

https://cdn.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.6.71

https://lore.kernel.org/all/3DB3A6D3-0D3A-4682-B4FA-407B2D3263B2@cloudflare.com/

there was not yet any update from xanmod side (first i wanted to hold 6.6.70 due to that). 
So we might want to wait for 6.6.71 then.

Do you customize your kernel config? (edit: seems not to, strange that then build for me, i just set v3 compilation, aside that i am on stock too)
