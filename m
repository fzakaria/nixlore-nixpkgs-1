From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-config.drv` fails to build with nix from master
Date: Fri, 01 Dec 2023 14:53:06 +0000
Message-ID: <271146.c1836251856@nixpkgs.nixlore.dev>
In-Reply-To: <271146@nixpkgs.nixlore.dev>
References: <271146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271146#issuecomment-1836251856
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason it escalates warnings to errors is [#139075 (comment)](https://github.com/NixOS/nixpkgs/pull/139075#discussion_r733615550)

Yeah, I guessed that would be something like that.
I suppose it could make sense to have a way to have these triggered as hard errors (although that would be a bit tricky to implement because that would mean having a setting that influences how the settings parser works :upside_down_face: )
