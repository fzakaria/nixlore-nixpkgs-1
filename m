From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: don't require network-online.target for multi-user.taget v2
Date: Sat, 28 Dec 2024 04:10:45 +0000
Message-ID: <365809.c2564165211@nixpkgs.nixlore.dev>
In-Reply-To: <365809@nixpkgs.nixlore.dev>
References: <365809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365809#issuecomment-2564165211
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should probably be reverted until things like #368262 and #368684 are fixed. It's affecting more stuff than expected (which is probably why it wasn't fully done in the past).
