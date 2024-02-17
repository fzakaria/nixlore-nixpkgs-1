From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32-bit Source games do not launch properly
Date: Sat, 17 Feb 2024 10:06:18 +0000
Message-ID: <271483.c1949922945@nixpkgs.nixlore.dev>
In-Reply-To: <271483@nixpkgs.nixlore.dev>
References: <271483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271483#issuecomment-1949922945
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, I was having this issue with Against the Storm after the game was updated (it used to run fine without), and fixed using @chaorace's `steam.override` from https://github.com/NixOS/nixpkgs/issues/271483#issuecomment-1847417013.
