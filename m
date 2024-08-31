From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.0.2 -> 9.1.0
Date: Sat, 31 Aug 2024 16:11:51 +0000
Message-ID: <338598.c2322949067@nixpkgs.nixlore.dev>
In-Reply-To: <338598@nixpkgs.nixlore.dev>
References: <338598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338598#issuecomment-2322949067
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recall some issues too. I’ll check on my SDK refactor branch once I have a working stdenv again. Once the Darwin refactor lands, you’ll be able to add `apple-sdk_11` as a build input, and that’s it. You get the 11.3 SDK unless something propagated a newer version to you (e.g., Swift will propagate the 13.3 SDK).

See https://discourse.nixos.org/t/on-the-future-of-darwin-sdks-or-how-you-can-stop-worrying-and-put-the-sdk-in-build-inputs/50574 for more information on the Darwin refactor.
