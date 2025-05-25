From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: make getFirstOutput support strings
Date: Sun, 25 May 2025 14:27:41 +0000
Message-ID: <410779.c2907857867@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779#issuecomment-2907857867
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If convenience for the `getExe` use case is the goal (a narrow goal, but alas), it'd be hard to beat `passthru.exe = "${getDev finalAttrs.finalPackage}/bin/sdl2-config";`.

That could then even be made compatible with `getExe` using the `lib` part of https://github.com/NixOS/nixpkgs/pull/173675/files
