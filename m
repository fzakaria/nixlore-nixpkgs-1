From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mprime: 30.8b15 -> 30.19b21
Date: Mon, 21 Apr 2025 21:17:26 +0000
Message-ID: <400625.c2819523178@nixpkgs.nixlore.dev>
In-Reply-To: <400625@nixpkgs.nixlore.dev>
References: <400625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400625#issuecomment-2819523178
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question for any reviewer: the `mprime` executable should be located in a writable directory because it wants to write output files to that directory. Should I add a wrapper script so that a copy is made to something like `$TMPDIR` or something like `$XDG_CACHE_DIR/mprime`?
