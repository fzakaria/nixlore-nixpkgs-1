From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable sysusers by default
Date: Sun, 18 Aug 2024 07:08:30 +0000
Message-ID: <264879.c2295153692@nixpkgs.nixlore.dev>
In-Reply-To: <264879@nixpkgs.nixlore.dev>
References: <264879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264879#issuecomment-2295153692
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is now impossible to enable sysusers on a system that has "normal users", meaning that any system that uses perlless activation and/or immutable /etc will fail to build.

They were not actual normal users because their uids was < 1000. So the "normal users" were a lie.
