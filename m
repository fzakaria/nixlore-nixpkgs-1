From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 03 Jan 2025 11:14:57 +0000
Message-ID: <368739.c2569064882@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2569064882
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> live disk

`/` is surely not supposed to be writeable; `/tmp` or `/dev/shm` maybe? Or mount your `/home/`…

But also — moving partitions around is more demanding/complex/risky than adding an extra device to the filesystem.
