From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages{12-git}.clang: don't swallow unsupported option errors when compiling + linking
Date: Thu, 26 Dec 2024 00:47:15 +0000
Message-ID: <356547.c2562045565@nixpkgs.nixlore.dev>
In-Reply-To: <356547@nixpkgs.nixlore.dev>
References: <356547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356547#issuecomment-2562045565
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Next LLVM bump will drop the patch. Also, we probably should be using `getVersionFile` in the event something conflicts.

yeah, it is merged upstream so I guess the next git update will conflict. `getVersionFile` was confusing enough that I've just been adding patches in the normal way -- I like that I can just type `gf` in my editor to view the patch, whether it be a local or remote file.

when this PR was merged it was not clear when upstream would accept the patch.

[edit] tho after looking at it a little `getVersionFile` doesn't seem that hard and does cleanup the code a bit.
