From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Fri, 12 Jul 2024 00:46:28 +0000
Message-ID: <287043.c2224224528@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-2224224528
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there a way to have separate networking configs in stage 1 and stage 2? that's my current blocker for switching to systemd initrd on one of my systems (there are more blockers on this and other systems, but they aren't directly related to networking)
