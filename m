From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Flutter's reference to the `arch` binary on macOS
Date: Mon, 18 Mar 2024 16:13:19 +0000
Message-ID: <295650.c2004349564@nixpkgs.nixlore.dev>
In-Reply-To: <295650@nixpkgs.nixlore.dev>
References: <295650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295650#issuecomment-2004349564
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've gotten the project cloned locally, but just running `nix-build -A darwin.system_cmds` doesn't seem to provide the `arch` binary, so this still doesn't work.

That PR was landed on staging, it'll take weeks for it to land on master.

> Would you mind a lot if I just changed this PR to use `/usr/bin/arch`, until this is resolved fully?

I'm OK with that.
