From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] linux-firmware: 20250506 -> 20250627
Date: Sun, 29 Jun 2025 10:14:54 +0000
Message-ID: <420777.c3016542093@nixpkgs.nixlore.dev>
In-Reply-To: <420777@nixpkgs.nixlore.dev>
References: <420777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420777#issuecomment-3016542093
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually did a proper cherry-pick of the commit. We had a non-released version of linux-firmware on master and reverted the bad version on the stable branches. Unfortunately, I forgot about 9538821df97280e3956b709acd0b91f5551ac608 and didn't notice the breakage in the CI before merging. Sorry about that.
