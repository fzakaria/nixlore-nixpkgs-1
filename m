From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: 3.6.0 -> 3.8.0
Date: Fri, 26 Jan 2024 17:15:29 +0000
Message-ID: <282286.c1912404901@nixpkgs.nixlore.dev>
In-Reply-To: <282286@nixpkgs.nixlore.dev>
References: <282286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282286#issuecomment-1912404901
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that nix set some cflags/ldflags/etc, which prevent successful compilation and libblake3.a does not appear.

The script does respect them https://github.com/GeopJr/blake3.cr/blob/main/src/compile_blake3.cr#L22-L23 maybe it shouldn't? if nix allows you to, you could try to unset them or set them to the ones from the script
