From: "ccalhoun1999" <ccalhoun1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waydroid-helper: fix dependencies and `WrapperArgs` issues
Date: Sat, 31 May 2025 03:58:59 +0000
Message-ID: <412027.c2924172781@nixpkgs.nixlore.dev>
In-Reply-To: <412027@nixpkgs.nixlore.dev>
References: <412027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412027#issuecomment-2924172781
X-GitHub-Login: ccalhoun1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unixutils.xxd should also be added as a dependency. I'm not sure what others are needed as tinybox seems to cover a lot of the dependency issues.
