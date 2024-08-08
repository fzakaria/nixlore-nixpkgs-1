From: "JalilArfaoui" <JalilArfaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing gmenu and gtop library gnome extension problem
Date: Thu, 08 Aug 2024 16:49:08 +0000
Message-ID: <325497.c2276256010@nixpkgs.nixlore.dev>
In-Reply-To: <325497@nixpkgs.nixlore.dev>
References: <325497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325497#issuecomment-2276256010
X-GitHub-Login: JalilArfaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, after trying those settings, I could not reboot at all. Gnome would crash on login. I had to revert to a configuration without tophat/gtop.

I found nothing in `journalctl` …
