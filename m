From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkiwix: 12.1.1 -> 13.0.0
Date: Mon, 27 Nov 2023 02:13:56 +0000
Message-ID: <269953.c1827022776@nixpkgs.nixlore.dev>
In-Reply-To: <269953@nixpkgs.nixlore.dev>
References: <269953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269953#issuecomment-1827022776
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updating `kiwix-tools` -> 3.6.0 in tandem with `libkiwix` -> 13.0.0 **works**. however, `kiwix` (kiwix-desktop) 2.3.1 then fails to build. this happened last time and upstream sorted it out after a few months so that all tips were compatible with eachother. so hopefully, we just wait.

i would re-open this and mark as blocked, but the branch is deleted (oops). i think r-ryantm will make a new PR with the next libkiwix release, and i can check for compatibility then.
