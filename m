From: "pixelb" <pixelb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 6.05.01 -> 6.7
Date: Tue, 16 Apr 2024 11:32:42 +0000
Message-ID: <300797.c2058874684@nixpkgs.nixlore.dev>
In-Reply-To: <300797@nixpkgs.nixlore.dev>
References: <300797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300797#issuecomment-2058874684
X-GitHub-Login: pixelb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What version of darwin is this? I can't repro on Darwin 21.6.0 (MacOSX 12.6).
The issue is that /dev/stdin returns a varying inode which GNU install(1) doesn't like
