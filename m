From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Sat, 28 Jun 2025 19:16:31 +0000
Message-ID: <420797.c3015991308@nixpkgs.nixlore.dev>
In-Reply-To: <420797@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#issuecomment-3015991308
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan Perhaps there was some confusion. There was no error, it compiled perfectly fine, and the generated code does not use frame pointers.

I checked on aarch64-linux, and will try x86_64-linux later just in case it was a fluke.
