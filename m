From: "davisrichard437" <davisrichard437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `ledger`
Date: Sat, 28 Dec 2024 20:32:02 +0000
Message-ID: <368785.c2564431295@nixpkgs.nixlore.dev>
In-Reply-To: <368785@nixpkgs.nixlore.dev>
References: <368785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368785#issuecomment-2564431295
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can likewise confirm on nixos-unstable. It does seem though that this was fixed in #359441, so it should land in unstable in a few days.

In the meantime, if you need ledger, you can run the following:

    $ nix shell github:nixos/nixpkgs/master#ledger

It will have to compile once but then it should be cached and run just fine.
