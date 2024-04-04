From: "binarious" <binarious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reaper can't parse yabridgectl's VSTs
Date: Thu, 04 Apr 2024 06:37:18 +0000
Message-ID: <301445.c2036304092@nixpkgs.nixlore.dev>
In-Reply-To: <301445@nixpkgs.nixlore.dev>
References: <301445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301445#issuecomment-2036304092
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a wine version mismatch. Installed `wineWow64Packages.full`, but `yabridgectl` is using staging which is broken right now (https://github.com/NixOS/nixpkgs/issues/300755). Sorry for the ping.
