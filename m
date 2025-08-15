From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: 2.4.1 -> 2.5.0
Date: Fri, 15 Aug 2025 11:41:34 +0000
Message-ID: <421920.c3191321613@nixpkgs.nixlore.dev>
In-Reply-To: <421920@nixpkgs.nixlore.dev>
References: <421920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421920#issuecomment-3191321613
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timbrown5 I've already specified `meta.platform = lib.platforms.linux`, so that's specified the package is only for Linux. Not sure why CI is running passthru tests for Darwin, or queued at least, but it's no biggie.
