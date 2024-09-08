From: "equirosa" <equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.22.0 -> 7.22.2, -aarch64: 7.19.0 -> 7.20.0
Date: Sun, 08 Sep 2024 00:51:46 +0000
Message-ID: <338944.c2336499241@nixpkgs.nixlore.dev>
In-Reply-To: <338944@nixpkgs.nixlore.dev>
References: <338944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338944#issuecomment-2336499241
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why ofborg didn’t ping me for this. The hash is wrong for AArch64 (unfortunately due to the emoji stripping you can’t just use `nix-prefetch-url`, it actually requires an AArch64 machine… we really need to build this from source already).
> 
> Thankfully ofborg has given the correct hash in the error.

Is there a way to try building it through some sort of emulation? I don't have any aarch64 machines. Side note, I just saw this and didn't notice when making a new PR, so I'll move those changes to here and close that one :sweat_smile: after we get the error again I'll fix the hash :grin:
