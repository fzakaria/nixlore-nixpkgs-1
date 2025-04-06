From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.10.6 -> 10.10.7
Date: Sun, 06 Apr 2025 11:38:18 +0000
Message-ID: <396414.c2781378683@nixpkgs.nixlore.dev>
In-Reply-To: <396414@nixpkgs.nixlore.dev>
References: <396414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396414#issuecomment-2781378683
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woah, that was way too fast for me… There's a big breaking change in this release that will break every setup using a reverse proxy…

For nixpkgs master, I would have liked this breaking change to be documented in the release notes. I'm not sure this should have been backported as-is, and I think we should see if we can revert the backport.
