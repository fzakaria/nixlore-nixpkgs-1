From: "WesleyAC" <WesleyAC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emscripten: attempts to write to /nix/store at runtime
Date: Sun, 21 Jan 2024 07:29:16 +0000
Message-ID: <282509.c1902541258@nixpkgs.nixlore.dev>
In-Reply-To: <282509@nixpkgs.nixlore.dev>
References: <282509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282509#issuecomment-1902541258
X-GitHub-Login: WesleyAC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who runs into this in the meantime, setting `EM_CACHE` to somewhere writable should get you up and running.
