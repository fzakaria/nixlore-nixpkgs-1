From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Tue, 03 Dec 2024 20:27:32 +0000
Message-ID: <359898.c2515485753@nixpkgs.nixlore.dev>
In-Reply-To: <359898@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898#issuecomment-2515485753
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looking at the manual now I'm seeing other examples of this style.

Yes, there's a significant documentation refactor going on.

> (None on more than one line, but they really should be split up a bit like this.)

IDK about `nixdoc` comments, but the nixpkgs manual has some types written over multiple lines, such as
```
runCommandWith :: {
  name :: name;
  stdenv? :: Derivation;
  runLocal? :: Bool;
  derivationArgs? :: { ... };
} -> String -> Derivation
```
(granted, I knew of that one because I wrote it, but I was pointed at other similar examples when I did :sweat_smile: )
