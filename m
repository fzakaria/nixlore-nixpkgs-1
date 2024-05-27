From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [23.11] nextcloud28: 28.0.5 -> 28.0.6, nextcloud29: 29.0.0 -> 29.0.1
Date: Mon, 27 May 2024 11:33:35 +0000
Message-ID: <315045.c2133284688@nixpkgs.nixlore.dev>
In-Reply-To: <315045@nixpkgs.nixlore.dev>
References: <315045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315045#issuecomment-2133284688
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`notify_push` build currently fails:
```
error: package `notify_push v0.1.0 (/build/source)` cannot be built because it requires rustc 1.74.0 or newer, while the currently active rustc version is 1.73.0
```
