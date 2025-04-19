From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean-css-cli: unbreak, refactor
Date: Sat, 19 Apr 2025 00:03:28 +0000
Message-ID: <398739.c2816374355@nixpkgs.nixlore.dev>
In-Reply-To: <398739@nixpkgs.nixlore.dev>
References: <398739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398739#issuecomment-2816374355
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Resolving this issue might be very similar to #396447.

originally that was my fix, but I changed to not checking for broken symlinks b/c imo it's cleaner
