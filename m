From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_zulu24_24.0.0_=E2=86=92_24.0.1?=
Date: Wed, 16 Jul 2025 21:51:05 +0000
Message-ID: <420014.c3081190870@nixpkgs.nixlore.dev>
In-Reply-To: <420014@nixpkgs.nixlore.dev>
References: <420014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420014#issuecomment-3081190870
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the update script is only run manually

Yeah, that is true. Most often even (https://github.com/NixOS/nixpkgs/issues/425551) the update scripts run against whatever nixpkgs instance turns out to be in `NIX_PATH`, which, well, is very much impure, but indeed it isn't even close to completing a cycle...

> With modern Java, "instance main methods" and `jbang` (to load Jackson or Gson) it's possible to write fairly concise Java tools in a single file, which is what I am experimenting with.

Alright. Sounds good. Looking forward to the implementation then :+1:




> You can count the number of `.java` files in Nixpkgs repo on one hand.

Yeah, I noticed :rofl:
