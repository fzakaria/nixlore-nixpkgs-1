From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 10 Jan 2025 11:16:04 +0000
Message-ID: <368739.c2582466292@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2582466292
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version control for as large a share of the manually created files as possible is very much recommended!

(Well, backups are recommended too, but they are subject to hardware costs for some kinds of content, while version-controlling all the text you ever type is usually a rounding error)

I now wonder if you have enabled filesystem-level deduplication or filesystem-level compression somehow.

Also, what does `btrfs filesystem df` say now?

(But all in all, I cannot exclude that you have ended up with `/nix` on a partition which is too small for comfortable use in a way that you prefer to use it…)
