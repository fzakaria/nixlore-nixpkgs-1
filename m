From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] julia_111{,-bin}: init at 1.11.0
Date: Sun, 13 Oct 2024 22:36:53 +0000
Message-ID: <347361.c2409226559@nixpkgs.nixlore.dev>
In-Reply-To: <347361@nixpkgs.nixlore.dev>
References: <347361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347361#issuecomment-2409226559
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there's a problem with the package resolution code in `julia-modules/package-closure.nix`. This often happens with new Julia versions; we'll have to tweak it.

BTW, if we're dropping Julia 1.6 here then we can also remove the `resolveCode1_6` in that file.
