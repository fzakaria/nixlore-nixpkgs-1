From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5: fix cross compilation
Date: Fri, 02 May 2025 02:16:51 +0000
Message-ID: <399981.c2846151726@nixpkgs.nixlore.dev>
In-Reply-To: <399981@nixpkgs.nixlore.dev>
References: <399981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399981#issuecomment-2846151726
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can go to the master branch, no?

before I retargeted it the rebuild count showed `rebuild-linux: 2501-5000`...

fcitx5 was very recently removed from the sdl3 closure though (https://github.com/NixOS/nixpkgs/pull/401534) -- maybe that did actually bring the rebuild count down to `11-100`?
