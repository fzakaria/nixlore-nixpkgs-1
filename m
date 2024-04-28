From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: Harden plex service
Date: Sun, 28 Apr 2024 22:34:31 +0000
Message-ID: <293118.r2027389048@nixpkgs.nixlore.dev>
In-Reply-To: <293118@nixpkgs.nixlore.dev>
References: <293118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293118#pullrequestreview-2027389048
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read through the systemd-exec manpage, the changes seem safe sans hardware acceleration and one typo. From a bit of googling i gather plex doesn't do any jit nor drm, making MemoryDenyWriteExecute safe
