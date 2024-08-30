From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fabric-ai: init at 1.4.14
Date: Fri, 30 Aug 2024 21:05:40 +0000
Message-ID: <335359.c2322335817@nixpkgs.nixlore.dev>
In-Reply-To: <335359@nixpkgs.nixlore.dev>
References: <335359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335359#issuecomment-2322335817
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you perhaps running an old nixpkgs commit on your system? maybe in the past buildGoModule used 1.22.3 and your nixpkgs is pinned to that version in the flake.lock file.
If so, then this workaround is not necessary because you won't get fabric-ai package in that old nixpkgs instance unless you update.
