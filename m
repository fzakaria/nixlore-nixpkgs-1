From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 0.4.23-alpha
Date: Wed, 05 Feb 2025 13:17:04 +0000
Message-ID: <379376.c2636831893@nixpkgs.nixlore.dev>
In-Reply-To: <379376@nixpkgs.nixlore.dev>
References: <379376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379376#issuecomment-2636831893
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is worth patching: The command `plakar version` prints out the wrong version (`v0.4.22-alpha`). The string has not been updated by upstream: https://github.com/PlakarKorp/plakar/blob/2cdb8ff985c59593e4cb7e50517e8ab5d3b18975/cmd/plakar/subcommands/version/version.go#L29C29-L29C30
> 
> If this was fixed by upstream or patched in nixpkgs, `versionCheckHook` could be used.

they're going to release a beta soon and it will be fixed
