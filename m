From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/misc: support old and new path-info output structure
Date: Thu, 30 May 2024 14:05:02 +0000
Message-ID: <315857.c2139633616@nixpkgs.nixlore.dev>
In-Reply-To: <315857@nixpkgs.nixlore.dev>
References: <315857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315857#issuecomment-2139633616
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that this, fixes the nix upgrade. I currently don't see a good replacement for this command in the old cli interface. If we make sure that we run this NixOS test on every nix version bump, than we can also fix it.
