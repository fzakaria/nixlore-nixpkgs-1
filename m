From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] host-spawn: init at 1.6.0
Date: Sun, 20 Oct 2024 02:07:12 +0000
Message-ID: <349674.c2424407448@nixpkgs.nixlore.dev>
In-Reply-To: <349674@nixpkgs.nixlore.dev>
References: <349674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349674#issuecomment-2424407448
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As best as I can tell, all relevant tests are complete.  The status indicator is still waiting on the host-spawn.passthru.tests on aarch64-darwin, but I don't believe this check is relevant since this package is now marked with `platforms = platforms.linux;`.
