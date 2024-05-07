From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc14, gfortran14, gnat14, gccgo14: init at 14.1.0
Date: Tue, 07 May 2024 19:22:29 +0000
Message-ID: <309788.c2099141736@nixpkgs.nixlore.dev>
In-Reply-To: <309788@nixpkgs.nixlore.dev>
References: <309788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309788#issuecomment-2099141736
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, they just imported some .m4 files from gettext 0.22 for compatibility, in https://github.com/gcc-mirror/gcc/commit/db50aea62595452db12565186cb520728540d987.
