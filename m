From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.7.1 -> 1.8.0, modernize
Date: Sun, 01 Jun 2025 12:21:32 +0000
Message-ID: <412888.c2927136396@nixpkgs.nixlore.dev>
In-Reply-To: <412888@nixpkgs.nixlore.dev>
References: <412888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412888#issuecomment-2927136396
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that is surprising. Does darwin use a different path to locate timezone data?
Looking at https://github.com/NixOS/nixpkgs/blob/f2cfb39fcaaf048edfd6db175fe03b2aca83da44/pkgs/by-name/li/libical/package.nix, we might have to disable the check on musl because that doesn't support TZDIR, but libical works on darwin so i am a little confused.
