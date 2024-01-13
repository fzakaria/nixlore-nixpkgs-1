From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seq66: fix build against `gcc-13`
Date: Sat, 13 Jan 2024 22:04:50 +0000
Message-ID: <280768.c1890779454@nixpkgs.nixlore.dev>
In-Reply-To: <280768@nixpkgs.nixlore.dev>
References: <280768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280768#issuecomment-1890779454
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great catch! I think it's a side-effect of a missing plugin path. As a result `qt` fails to find any rendering backends. Attempted to fix as `seq66: enable Qt wrapper to fix plugin loading`. This allows starting GUI for me.
