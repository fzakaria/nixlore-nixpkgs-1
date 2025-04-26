From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge: Add option for web listening interface
Date: Sat, 26 Apr 2025 16:44:21 +0000
Message-ID: <398438.c2832425793@nixpkgs.nixlore.dev>
In-Reply-To: <398438@nixpkgs.nixlore.dev>
References: <398438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398438#issuecomment-2832425793
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The branch targets `release-24.11` because that's what I tested with. The same change should work on `master` as well (but I did not test it, when I tried some other packages failed to build).

We generally don't merge new stuff into the stable branch directly. Please target this PR at master first and when it's approved and merged there, you can backport the change if needed.
