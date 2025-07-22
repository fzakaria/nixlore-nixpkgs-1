From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE partition manager refuses to touch bcachefs and exfat partitions
Date: Tue, 22 Jul 2025 03:35:46 +0000
Message-ID: <371936.c3100689241@nixpkgs.nixlore.dev>
In-Reply-To: <371936@nixpkgs.nixlore.dev>
References: <371936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371936#issuecomment-3100689241
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue, and it seems like the required packages are in fact listed at the link you provided.

I can also directly run programs provided by `exfatprogs` after just enabling partition manager, so seems like they're being installed (but not recognized?).
