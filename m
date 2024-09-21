From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kabeljau: Disable on Darwin
Date: Sat, 21 Sep 2024 21:48:03 +0000
Message-ID: <343347.c2365331647@nixpkgs.nixlore.dev>
In-Reply-To: <343347@nixpkgs.nixlore.dev>
References: <343347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343347#issuecomment-2365331647
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like it's trying to write to home. Have you tried to set HOME for just the Inkscape command to make it write to a temporary directory?

Setting `HOME=$TMPDIR` in the install script right before calling Inkscape doesn't help. Same BPT 5 trap, same troubles with Fontconfig.

Setting `INKSCAPE_PROFILE_DIR=$TMPDIR` fares no better.
