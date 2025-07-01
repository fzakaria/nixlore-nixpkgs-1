From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-dns: 1.2.11 -> 1.3.4
Date: Tue, 01 Jul 2025 16:55:35 +0000
Message-ID: <404982.c3024825220@nixpkgs.nixlore.dev>
In-Reply-To: <404982@nixpkgs.nixlore.dev>
References: <404982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404982#issuecomment-3024825220
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @felbinger with netbox 4.3 in unstable, do you see a path for this version bump to be merged? With netbox 4.2 marked as unsafe/EOL, my expectation would be that it is not a supported version anymore. This also affects `netbox-qrcode`, which has yet to be updated to `0.0.18` and lacks netbox 4.3 support.
> 
> I have tested this update for 1.3.3 on our 4.3 instance at `$work` and it works fine. However, for our build, I also needed to add `netaddr` as python dependencies. `netbox-qrcode` just required a version bump of the source.

I'm kinda busy at the moment. But feel free to do it, feel free to ping me for review
