From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlite-interactive: fails to find readline
Date: Thu, 03 Jul 2025 19:40:49 +0000
Message-ID: <421157.c3033413381@nixpkgs.nixlore.dev>
In-Reply-To: <421157@nixpkgs.nixlore.dev>
References: <421157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421157#issuecomment-3033413381
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's an `autosetup` regression. Now it tried to find `readline.h` in predefined set of directories.
