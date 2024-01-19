From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Fri, 19 Jan 2024 23:04:27 +0000
Message-ID: <264552.c1901269107@nixpkgs.nixlore.dev>
In-Reply-To: <264552@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#issuecomment-1901269107
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @h7x4, the recursive type exploded in the doc building process because of the infinite recursion. I replaced it with a non-recursive variant.

I changed the test so that it now checks if `watchdogctl` can connect to the daemon and runs the builtin tests, so if they pass, it surely works! :)
