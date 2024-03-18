From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 6.7 -> 6.8.9
Date: Mon, 18 Mar 2024 20:29:40 +0000
Message-ID: <295485.c2004925248@nixpkgs.nixlore.dev>
In-Reply-To: <295485@nixpkgs.nixlore.dev>
References: <295485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295485#issuecomment-2004925248
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will break at least busybox: https://bugs.busybox.net/show_bug.cgi?id=15934
