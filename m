From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Thu, 12 Sep 2024 15:47:22 +0000
Message-ID: <326623.c2346653373@nixpkgs.nixlore.dev>
In-Reply-To: <326623@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#issuecomment-2346653373
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like [`v23`](https://github.com/OpenVPN/openvpn3-linux/releases/tag/v23) has been released recently, so I will soon take a look at the changes and fixes and adopt the PR.

Correct!  I usually announce new releases on the openvpn-devel and openvpn-user mailing lists

https://www.mail-archive.com/openvpn-devel@lists.sourceforge.net/msg29065.html

The git tags will be pushed out about the same time as well.

> Seems nice to me that we will skip the `_dev`-tagged version.

Some background for this tagging ... The `_dev` tag (and other) may appear from time to time.  It attempts to signal the code quality.  `_dev` is development snapshots.   `_beta` has been used in the past and may appear again, that is more stable than development snapshots.  Releases without a "tag" are stable releases.   Only stable releases will be available for .deb/.rpm users via the repositories hosted packages.openvpn.net.

Which versions you want to publish in NixOS are entirely up to you.  Or if you want to have a parallel package with a different naming to have separate builds between stable releases and non-stable releases.  You know your user base and the packaging policies best.
