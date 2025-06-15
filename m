From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Sun, 15 Jun 2025 22:12:00 +0000
Message-ID: <415996.c2974717826@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#issuecomment-2974717826
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@silvanshade it looks like TBB introduced cmake files with v2021.13.0, and blender killed manual TBB support with v4.5, depending on those introduced files, so this explains why it now requires v13, but it also complicates the heck out of trying to use older versions of TBB, I might try debugging the issue more before making random guesses about what is causing the issue, thanks for your input anyway.
