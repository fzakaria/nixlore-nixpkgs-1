From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable sysusers by default
Date: Sat, 17 Aug 2024 22:56:13 +0000
Message-ID: <264879.c2295019195@nixpkgs.nixlore.dev>
In-Reply-To: <264879@nixpkgs.nixlore.dev>
References: <264879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264879#issuecomment-2295019195
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is now impossible to enable sysusers on a system that has "normal users", meaning that any system that uses perlless activation and/or immutable /etc will fail to build.
