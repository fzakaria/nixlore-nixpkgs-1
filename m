From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] openssh: 9.3p2 -> 9.6p1
Date: Wed, 20 Dec 2023 20:17:59 +0000
Message-ID: <275587.c1865079305@nixpkgs.nixlore.dev>
In-Reply-To: <275587@nixpkgs.nixlore.dev>
References: <275587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275587#issuecomment-1865079305
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems wrong to do this, as it is a different upgrade (meaning: 9.3p2 -> 9.6p1 instead of 9.5p2 -> 9.6p1). But I can also cherry-pick, if I'm wrong
