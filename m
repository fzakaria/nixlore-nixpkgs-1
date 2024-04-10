From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Icecast: add test module and minor fix.
Date: Wed, 10 Apr 2024 15:40:43 +0000
Message-ID: <303027.c2047887510@nixpkgs.nixlore.dev>
In-Reply-To: <303027@nixpkgs.nixlore.dev>
References: <303027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303027#issuecomment-2047887510
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After trying to get streaming working, I'm convinced the current configuration isn't enough, it's too inflexible.

as you can see here: https://github.com/YellowOnion/nixos-config/blob/master/selene.nix#L153-L174

setting up an SSL port doesn't quite work, and `source-password` needs to be provided usually, luckily the xml is parsed correctly and those tags are merged.
