From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libcdio: refactor
Date: Sat, 03 May 2025 16:35:42 +0000
Message-ID: <393134.c2848701929@nixpkgs.nixlore.dev>
In-Reply-To: <393134@nixpkgs.nixlore.dev>
References: <393134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393134#issuecomment-2848701929
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to fetchFromGitHub broke cross-compilation... I tried making it work with the fetchFromGitHub but unsuccessfully.
https://github.com/misuzu/nixpkgs/commit/169d1056d9b67d58e056f181021a7bd86202b1e5 this worked for me, should I open a PR or maybe you have some other suggestions?
