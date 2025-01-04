From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 6.4.breeze6.4.0
Date: Sat, 04 Jan 2025 10:03:27 +0000
Message-ID: <318772.c2571088305@nixpkgs.nixlore.dev>
In-Reply-To: <318772@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772#issuecomment-2571088305
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting an error compiling with the latest unstable branch. It's been building fine until the last few branch updates.

It's an upstream issue https://github.com/paulmcauley/klassy/issues/171#issuecomment-2540543430

It can be built after applying this patch https://aur.archlinux.org/cgit/aur.git/plain/project-version.patch?h=klassy
