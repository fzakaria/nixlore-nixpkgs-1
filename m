From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: don't modify boot order on bootloader update
Date: Wed, 21 May 2025 15:43:29 +0000
Message-ID: <409409.c2898431857@nixpkgs.nixlore.dev>
In-Reply-To: <409409@nixpkgs.nixlore.dev>
References: <409409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409409#issuecomment-2898431857
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this still isn't working.

I used the commit from this PR (https://github.com/JohnRTitor/nixpkgs/commit/3616a7112256855520b2e9da2db7e9403f3a02fc).

Perhaps we could add a printf to see whether we are actually applying the right flag.
