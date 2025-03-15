From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Sat, 15 Mar 2025 06:40:25 +0000
Message-ID: <387727.c2726284870@nixpkgs.nixlore.dev>
In-Reply-To: <387727@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#issuecomment-2726284870
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsStatic status: Fixed openssl, fixed tzdata, but now libpq is being problematic because it always tries to build both static and dynamic executables, and the freebsd pkgsStatic stdenv just straight up cannot do dynamic stuff. I think I am going to leave that one to rest for now.

Will merge this if no more objections in the next several hours.
