From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_freedv:_clean_up_and_add_pre=E2=80=90release_ve?= =?utf-8?q?rsion?=
Date: Mon, 04 Nov 2024 09:20:24 +0000
Message-ID: <353355.c2454185126@nixpkgs.nixlore.dev>
In-Reply-To: <353355@nixpkgs.nixlore.dev>
References: <353355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353355#issuecomment-2454185126
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks - and oh I see - I thought by that you meant it's without or with its own inbuilt version rather than fail to build with `error: could not find git for clone of build_rade`. Fair enough!

Fetching additional repositories during the build is difficult because of the sandbox.

The best way in my opinion is to have these dependencies as separate packages, like the LPCNet fork used in FreeDV.

If you feel up to it, feel free to adapt the CMakeLists.txt accordingly. We can then include the patch in nixpkgs and perhaps submit it to upstream.
