From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 24.4 -> 25.3
Date: Thu, 02 Nov 2023 02:41:16 +0000
Message-ID: <264902.c1789972578@nixpkgs.nixlore.dev>
In-Reply-To: <264902@nixpkgs.nixlore.dev>
References: <264902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264902#issuecomment-1789972578
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should wait until 23.11 is out before doing this update.

>Note: I had to manually set the abseil version to a more recent one (202308) instead of the default one (202301).
Maybe it should be consider to bump the default abseil-cpp to a newer version.

Indeed, this pin would result in many packages to have multiple version of abseil in their closures. On paper abseil supports that, but even if it doesn't cause any build failures it would still be a waste of resources, imho.
