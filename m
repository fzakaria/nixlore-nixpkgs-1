From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Thu, 19 Dec 2024 19:22:50 +0000
Message-ID: <359145.c2555609939@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2555609939
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a bit worrying that it works for you with Cargo hash `sha256-o3Y37W6d2kVI6zsyrOZ8UJXehhDVeFYE+BZPiMq3ArY=`, because I think that was the hash with the big endian files; but I could be mistaken, I got so confused by this thing -- Let's just see what CI says. (Hopefully, if it is the wrong hash, it should be the wrong hash **everywhere**!)

It's weird, I'll try to rebuild with the --repair flag

UPD: Yeah, now it requires `sha256-bk5993v0wn/emzJKvxaPBYjqCmP0BpOuFMga7ZOyqXg=`
