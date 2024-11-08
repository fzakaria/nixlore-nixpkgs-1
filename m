From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: 0.4-unstable-2024-09-15 -> 0.5
Date: Fri, 08 Nov 2024 07:58:29 +0000
Message-ID: <354326.c2463991711@nixpkgs.nixlore.dev>
In-Reply-To: <354326@nixpkgs.nixlore.dev>
References: <354326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354326#issuecomment-2463991711
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to make this same upgrade, but when testing the package on my system (from a newly forked branch), it didn't actually work for me. see #352725. So i never submitted the PR. Did this issue manifest for you at all? Is the package actually broken with new mesa or is it just because the version was newer than my system driver? (and, if it is just that it was newer, would you happen to know why that doesn't work? a patch release ought to be backwards compatible for a non-DRM master?)
