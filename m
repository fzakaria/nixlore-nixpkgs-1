From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Wed, 08 Jan 2025 14:22:42 +0000
Message-ID: <368739.c2577795783@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2577795783
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: size — do you use Nix store optimisation? Hardlinks are hard to track correctly in terms of content size.

Do you have anything in user profiles? What is the `/nix/` size according to `du -sh`?

I would recommend `ncdu` for looking at what else might be consuming space on `/`. (At least if your store is ≈10GiB and it is unclear where the other ten come from)

Re: pip: maybe follow GitHub suggestion and ask for review from Martin Weinelt

Re: Termius — maybe wait a bit more, yeah. But  at least this shouldn't accumulate merge conflicts, or does it?
