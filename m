From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-auth: package improvements
Date: Mon, 04 Nov 2024 13:43:56 +0000
Message-ID: <353166.c2454753847@nixpkgs.nixlore.dev>
In-Reply-To: <353166@nixpkgs.nixlore.dev>
References: <353166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353166#issuecomment-2454753847
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an idea, not tested:

Another approach would be to update to ente-io/ente#3334 and commit `e75913cb965136b4048a178c6820f4baac1e8c97`.

That PR got tested before merge I think so it wouldn't be to a completely random revision.
The binary change would happen in unstable and be a bit more visible through the version `4.0.2-unstable-<date>`.
It could avoid the maintenance cost of an alias script or one could keep it only in unstable till the next version.

What about the desktop file, does it also change or only `Exec`? (Didn't look as I am on mobile right now)
