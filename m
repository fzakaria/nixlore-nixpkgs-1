From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 31 Jan 2025 18:05:39 +0000
Message-ID: <368739.c2628003636@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2628003636
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue will be like that: «I need to re-install _everything_ as no paths are valid» → «This includes a copy of Nix» → «Why is there another copy of Nix with unclear status in the way, and some of the files are in use».

Not 100% sure what happens next, but probably more annoyance than the resizing dance.

And even if the things work out, it will re-download everything because it won't know what of the stuff already there to trust.
