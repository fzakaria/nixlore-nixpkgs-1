From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-17
Date: Tue, 09 Jul 2024 06:54:04 +0000
Message-ID: <325656.c2216740245@nixpkgs.nixlore.dev>
In-Reply-To: <325656@nixpkgs.nixlore.dev>
References: <325656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325656#issuecomment-2216740245
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo hey! I have resolved that, thanks for the input, I had forgotten to change it.
~By the way, why is that one check failing? O.o~ Missing `inherit` in in `all-packages`. Fixed : )
