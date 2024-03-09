From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: fix silent failure for uefiCapsuleSettings to ever be added
Date: Sat, 09 Mar 2024 19:03:51 +0000
Message-ID: <294544.c1986950192@nixpkgs.nixlore.dev>
In-Reply-To: <294544@nixpkgs.nixlore.dev>
References: <294544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294544#issuecomment-1986950192
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I'm irritatingly not great at reading nix language stuff 😅

(It took me reading through the module a few times to realize why the `uefi_capsule` section disappeared recently, so it's easy to miss and I probably would have missed it too if reviewing ❤️)
