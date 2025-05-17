From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_z3:_4.14.1_=E2=86=92_4.15.0,_z3=5F4=5F14:_drop?=
Date: Sat, 17 May 2025 12:44:25 +0000
Message-ID: <407728.c2888367485@nixpkgs.nixlore.dev>
In-Reply-To: <407728@nixpkgs.nixlore.dev>
References: <407728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407728#issuecomment-2888367485
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As does this one? What I mean is that when the other versions were dropped, nothing else was put in it's place, the packages are entirely gone, I just continued that pattern:

Oh right, at the moment we only ship one z3 version, yes. I checked the 24.11 package list earlier.
I think aliases should have been added for all removed versions. Reason is that it makes updates a lot easier, since instead of "attribute z3_4_13 missing" you would get the error message specified in aliases.nix
