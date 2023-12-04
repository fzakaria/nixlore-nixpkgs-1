From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: Fix posix_spawn use on Darwin, Hurd, and other platforms
Date: Mon, 04 Dec 2023 16:55:56 +0000
Message-ID: <272047.c1839070982@nixpkgs.nixlore.dev>
In-Reply-To: <272047@nixpkgs.nixlore.dev>
References: <272047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272047#issuecomment-1839070982
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with `guile-ncurses` (error definitely seems unrelated: `extra_type.c:107:7: error: call to undeclared function 'sleep'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]`)
