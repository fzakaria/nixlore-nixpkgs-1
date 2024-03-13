From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SVP broken by mpv 0.37.0's vf-del removal
Date: Wed, 13 Mar 2024 03:27:12 +0000
Message-ID: <295429.c1993317046@nixpkgs.nixlore.dev>
In-Reply-To: <295429@nixpkgs.nixlore.dev>
References: <295429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295429#issuecomment-1993317046
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. SVP package in nixpkgs will be broken. However I also have this SVP package on my NUR, and have daily CI runs to rebuild packages, so once it breaks I will notice and make a fix.
2. It isn't necessary. I can rebase the patch on mainline mpv as needed.
3. I will add them.
4. I can't think of any good way for now.
