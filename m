From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd-dispatcher: fix runtime failure on startup
Date: Sun, 05 May 2024 18:15:41 +0000
Message-ID: <309315.c2094901341@nixpkgs.nixlore.dev>
In-Reply-To: <309315@nixpkgs.nixlore.dev>
References: <309315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309315#issuecomment-2094901341
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where exactly do you see the error? I'm using the module like this https://wiki.nixos.org/wiki/Systemd/networkd/dispatcher
I can't see the error in `journalctl -u networkd-dispatcher`
