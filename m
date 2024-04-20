From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 1.4.27 -> 1.5.2
Date: Sat, 20 Apr 2024 11:08:23 +0000
Message-ID: <305499.c2067640564@nixpkgs.nixlore.dev>
In-Reply-To: <305499@nixpkgs.nixlore.dev>
References: <305499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305499#issuecomment-2067640564
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The release notes mention that the underlying dependency was updated to electron 30: https://github.com/IsmaelMartinez/teams-for-linux/releases/tag/v1.4.28
> 
> I haven't tested it yet, but it seems better to me to wait with this update until we have electron 30 in nixpkgs.

`teams-for-linux` is build from source

`Electron version upgraded 30.0.0` means that binaries published by IsmaelMartinez are using electron 30, this doesn't mean that it's not compatible with electron 29

ofcourse i'll leave it upto you, this is informative only
