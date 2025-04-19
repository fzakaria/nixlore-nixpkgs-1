From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vgmstream: disable CELT support on non-x86_64
Date: Sat, 19 Apr 2025 16:35:55 +0000
Message-ID: <399984.c2816775301@nixpkgs.nixlore.dev>
In-Reply-To: <399984@nixpkgs.nixlore.dev>
References: <399984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399984#issuecomment-2816775301
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it would probably build and run fine, the build code has just rotted in the about 20 years since that code was released

…unfortunately that means that nixpkgs doesn’t presently possess a way of fixing that cleanly without introducing a mass rebuild
