From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: remove from top-level
Date: Sun, 26 Nov 2023 12:42:02 +0000
Message-ID: <270084.c1826774123@nixpkgs.nixlore.dev>
In-Reply-To: <270084@nixpkgs.nixlore.dev>
References: <270084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270084#issuecomment-1826774123
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure hardware is the right place as it does not install any drivers. iirc I put it in tasks as it's the same place as `swraid.nix`, which is probably the closest tool in nixpkgs. Maybe under `services` is best?
