From: "lunananananananana" <lunananananananana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: thunderbolt dock doesn't work on kernel 6.12.34
Date: Sun, 29 Jun 2025 16:41:22 +0000
Message-ID: <420730.c3016847645@nixpkgs.nixlore.dev>
In-Reply-To: <420730@nixpkgs.nixlore.dev>
References: <420730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420730#issuecomment-3016847645
X-GitHub-Login: lunananananananana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to figure out how bisecting works, looks like torvalds/linux@74aca5ca341de6b8ebe91f54925eea2c911de33f is the culprit. If I compile 6.12.34 but with that commit reverted the dock works as expected
