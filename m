From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Tue, 06 Feb 2024 02:01:22 +0000
Message-ID: <285660.c1928646794@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1928646794
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the driver installed on the KDE Neon VM, but I still couldn't find the `PenTabletrc` string. (Need to keep in mind that the tablet is not connected)

I investigated the behavior in various communities, and it seems that at least in older versions, the specification was to write directly to files under `/usr/`. https://www.reddit.com/r/XPpen/comments/12xgoq0/linux_driversutility_the_most_insecure_piece_of/

Anyway, as you say, `buildFHSEnv` is a pain, so I think it's okay to push it here.
