From: "matj1" <matj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pcsx2
Date: Sat, 10 Feb 2024 20:21:16 +0000
Message-ID: <287704.c1937112301@nixpkgs.nixlore.dev>
In-Reply-To: <287704@nixpkgs.nixlore.dev>
References: <287704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287704#issuecomment-1937112301
X-GitHub-Login: matj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it isn't. I thought that `nixos-rebuild switch` also automatically updates packages, but it seems that `--upgrade` is required for that. I ran that with `--upgrade`, and it works now.
