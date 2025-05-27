From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_swww_0.9.5_=E2=86=92_0.10.0?=
Date: Tue, 27 May 2025 13:49:32 +0000
Message-ID: <411335.c2912591416@nixpkgs.nixlore.dev>
In-Reply-To: <411335@nixpkgs.nixlore.dev>
References: <411335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411335#issuecomment-2912591416
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your work! I have also implemented a different workaround, which patches the build script instead of changing the wayland package. See: [LordMZTE@c536fb5](https://github.com/LordMZTE/nixpkgs/commit/c536fb53c3df103647d1207b7243957338140282) (branch: https://github.com/LordMZTE/nixpkgs/tree/swww-update)
> 
> I can create a PR from this branch if you'd like, or we could wait for a fix upstream.

That actually seems like a pretty decent fix in the meantime, I'm not sure how much of this is upstream's problem since I suspect on most distros `wayland.xml` is just packaged with wayland instead, but don't quote me on that.
