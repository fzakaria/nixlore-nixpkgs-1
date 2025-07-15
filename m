From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_zulu24_24.0.0_=E2=86=92_24.0.1?=
Date: Tue, 15 Jul 2025 22:34:19 +0000
Message-ID: <420014.c3075953254@nixpkgs.nixlore.dev>
In-Reply-To: <420014@nixpkgs.nixlore.dev>
References: <420014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420014#issuecomment-3075953254
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan said:

> I have started a PoC nushell-based branch 

TIL about nushell. Looks cool! In the short run it's ok to duplicate this work, but what do you think would be the best solution long-term?  Java (with `jbang` to download Jackson or another JSON library) can do the job and might be nice if Nix JVM maintainers are mostly Java devs and/or comfortable coding in Java. `nushell` looks nice and I would be happy to learn if if we can combine efforts. What do you think other Nix JDK contributors would prefer?

Note that one of my goals is to add support for JDK 25-EA and my `JavaQuery.java` script has preliminary support for it. I used it to make this draft PR: https://github.com/NixOS/nixpkgs/pull/421377
