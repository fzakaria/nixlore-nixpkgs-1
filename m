From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Known `fetchpatch` and `fetchpatch2` issues
Date: Sat, 03 Aug 2024 00:23:52 +0000
Message-ID: <266556.c2266296738@nixpkgs.nixlore.dev>
In-Reply-To: <266556@nixpkgs.nixlore.dev>
References: <266556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266556#issuecomment-2266296738
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New one: `stripLen` is applied before `includes`/`excludes`, which hardcode `-p1`, so they don’t interact properly :(
