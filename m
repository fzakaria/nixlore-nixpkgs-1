From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Constant Moonraker warnings
Date: Sat, 16 Dec 2023 19:52:03 +0000
Message-ID: <273678.c1858917400@nixpkgs.nixlore.dev>
In-Reply-To: <273678@nixpkgs.nixlore.dev>
References: <273678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273678#issuecomment-1858917400
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moonraker provides a script for MainsailOS and FluiddPi which fixes this by [creating a symlink](https://github.com/Arksine/moonraker/blob/6d8cb762ffca1bd151d98e0cec5b66b966965014/scripts/data-path-fix.sh#L59). How about we do the same or add a bind mount to the serviceConfig?
