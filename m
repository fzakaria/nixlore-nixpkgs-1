From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Fri, 11 Oct 2024 11:55:48 +0000
Message-ID: <338181.c2407256487@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#issuecomment-2407256487
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I changed the commits so we are using a `/tmp` on `/tmpfs` now. 
I sadly cannot change the title of the PR to `tmp.nix: mount tmp on tmpfs`, so if someone else could do that, please.

I also couldn't figure out a way to change the default tempdir, just for Linux. If someone could point me to the right file to modify, I'll figure that out, and swap the commit order so the release log commit is after the `tmpdir` commit.

Ultimately, for this change we might have to wait for: https://github.com/NixOS/nix/issues/8995?
