From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nchat:_3.67_=E2=86=92_5.2.11,_move_to_by-name,_?= =?utf-8?q?add_luftmensch-luftmensch_to_maintainers?=
Date: Wed, 02 Oct 2024 06:37:32 +0000
Message-ID: <345606.c2387729033@nixpkgs.nixlore.dev>
In-Reply-To: <345606@nixpkgs.nixlore.dev>
References: <345606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345606#issuecomment-2387729033
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error also occurs on Linux so is not darwin specific. I'm pretty sure this happens because of this:
https://github.com/d99kris/nchat/blob/master/src/main.cpp#L78
We'll probably have to patch for this for both Linux and Darwin.
