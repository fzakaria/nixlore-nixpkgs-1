From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: thunderbolt dock doesn't work on kernel 6.12.34
Date: Mon, 30 Jun 2025 19:33:22 +0000
Message-ID: <420730.c3020458332@nixpkgs.nixlore.dev>
In-Reply-To: <420730@nixpkgs.nixlore.dev>
References: <420730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420730#issuecomment-3020458332
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I can reproduce it, but only on the other USB port. The patch seems to fix it for me too.
