From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] PHP 8.2 and 8.3 fixes for libxml2 2.13
Date: Sun, 28 Jul 2024 06:26:00 +0000
Message-ID: <330299.c2254361181@nixpkgs.nixlore.dev>
In-Reply-To: <330299@nixpkgs.nixlore.dev>
References: <330299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330299#issuecomment-2254361181
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you enabled tests on the soap part.  They pass on aarch64-darwin for me, but clearly not on *-linux, so let me simply disable them on Linux again.
