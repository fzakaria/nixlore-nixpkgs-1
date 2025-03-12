From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: fix starting a multiplayer game
Date: Wed, 12 Mar 2025 18:21:54 +0000
Message-ID: <389068.c2718738959@nixpkgs.nixlore.dev>
In-Reply-To: <389068@nixpkgs.nixlore.dev>
References: <389068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389068#issuecomment-2718738959
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The EditorConfig check complains about the format of `de.u`. Any ideas how we could work around that, @dwt?

Never had that before. I guess we could check it in as a .zip? I mean, I'ts basically a binary file with lots of strings in it.
