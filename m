From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Tue, 19 Mar 2024 03:12:00 +0000
Message-ID: <296581.c2005674660@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#issuecomment-2005674660
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized I forgot to push the changes necessary to make the bootstrap files build cross. I've done that now, which was actually difficult due to the fact that I haven't rebuilt the bootstrap tarball since prior to the switch to llvm17.

I believe all expressed concerns have been either addressed or responded to.
