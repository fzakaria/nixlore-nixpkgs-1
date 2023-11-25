From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-mode: update sourceRoot location
Date: Sat, 25 Nov 2023 21:07:31 +0000
Message-ID: <268671.c1826420152@nixpkgs.nixlore.dev>
In-Reply-To: <268671@nixpkgs.nixlore.dev>
References: <268671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268671#issuecomment-1826420152
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is basically what I did when I first opened the PR. 

I haven't seen it before

> Could you explain why your way is preferred?

I believe it conveys the original intent of this piece of code:  `sourceRoot` is the source root directory where the build starts, while `src` is the source file itself.

But it is mostly a nitpick.
