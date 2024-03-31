From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [23.11] nextcloud26: 26.0.12 -> 26.0.13, nextcloud27: 27.1.7 -> 27.1.8, nextcloud28: 28.0.3 -> 28.0.4
Date: Sun, 31 Mar 2024 21:15:00 +0000
Message-ID: <300349.c2028906738@nixpkgs.nixlore.dev>
In-Reply-To: <300349@nixpkgs.nixlore.dev>
References: <300349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300349#issuecomment-2028906738
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to remove the notify_push cherry-pick:
```
error: package `notify_push v0.1.0 (/build/source)` cannot be built because it requires rustc 1.74.0 or newer, while the currently active rustc version is 1.73.0
```
