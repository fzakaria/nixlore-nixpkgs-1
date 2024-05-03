From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 6.7 -> 6.8.9
Date: Fri, 03 May 2024 11:25:43 +0000
Message-ID: <295485.c2092813125@nixpkgs.nixlore.dev>
In-Reply-To: <295485@nixpkgs.nixlore.dev>
References: <295485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295485#issuecomment-2092813125
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Busybox is undermaintained upstream.  If there's still no fix once breaking changes are allowed again, let's just disable the corresponding Busybox config option.
