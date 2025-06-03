From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Tue, 03 Jun 2025 16:06:32 +0000
Message-ID: <413255.c2936136570@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2936136570
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest update, FEXConfig will properly initialize HostThunks and GuestThunks automatically **if `~/.fex-emu/Config.json` does not already exist**. The paths won't be updated automatically when updating the FEX package though, so we'll still want to fix this by hardcoding the proper paths in the FEX source.
