From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_8,linux_6_9: remove
Date: Sat, 03 Aug 2024 16:58:16 +0000
Message-ID: <331717.c2267046694@nixpkgs.nixlore.dev>
In-Reply-To: <331717@nixpkgs.nixlore.dev>
References: <331717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331717#issuecomment-2267046694
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> depends if the update script will just put it back again

It shouldn’t, but it should also remove them automatically:

https://github.com/NixOS/nixpkgs/blob/90ee91b6d6bee695707a3b6af6e6d475da07fdee/pkgs/os-specific/linux/kernel/hardened/update.py#L212-L215
