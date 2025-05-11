From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: 0.13.2 -> 0.24.2, move to by-name, adopt
Date: Sun, 11 May 2025 16:16:18 +0000
Message-ID: <405121.c2869963520@nixpkgs.nixlore.dev>
In-Reply-To: <405121@nixpkgs.nixlore.dev>
References: <405121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405121#issuecomment-2869963520
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW I created a patch about make the dataDir args using current working directory. Currently it use the binary dir (In nix store).

I See, this is an issue when a relative path is used for the data dir...
But I don't think this is an issue we should fix downstream with a patch. When you think about it, every proper packaging system has a read only binary path. I. E. This isn't a nixpkgs specific issue and should be handled upstream. From what I can see, others simply provide an absolute path and are done with it.
