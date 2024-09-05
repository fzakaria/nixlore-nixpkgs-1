From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xanmod_stable fails to build with ZFS support.
Date: Thu, 05 Sep 2024 12:08:55 +0000
Message-ID: <338764.c2331355698@nixpkgs.nixlore.dev>
In-Reply-To: <338764@nixpkgs.nixlore.dev>
References: <338764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338764#issuecomment-2331355698
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just saw #339696 was merged. I think I'll stick with LTS Xanmod for now.

I'll draft a feature request for a parameterised ` config.boot.zfs.package.latestCompatibleLinuxPackages` at some point, though.

Seeing as LTS Xanmod works on my system, I will close this issue as completed.
