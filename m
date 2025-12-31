From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build against an older libc, keep the newest in the runtime closure
Date: Wed, 31 Dec 2025 16:40:07 +0000
Message-ID: <303405.c3702488541@nixpkgs.nixlore.dev>
In-Reply-To: <303405@nixpkgs.nixlore.dev>
References: <303405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303405#issuecomment-3702488541
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, this should just be some sort of config option when linking against glibc.

Just like Android's target and min SDK versions.
