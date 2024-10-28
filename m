From: "cryptoluks" <cryptoluks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Burpsuite integrated browser doesn't work (unstable channel, version 2024.6.6)
Date: Mon, 28 Oct 2024 09:44:11 +0000
Message-ID: <338013.c2441079514@nixpkgs.nixlore.dev>
In-Reply-To: <338013@nixpkgs.nixlore.dev>
References: <338013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338013#issuecomment-2441079514
X-GitHub-Login: cryptoluks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cryptoluks I checked after your PR was merged but the browser still doesn't spawn :(

Which commit did you try? Since the last issue, the browser has had a new requirement related to a `udev` dependency.

Please refer to [this pull request](https://github.com/NixOS/nixpkgs/pull/350961) and [this issue](https://github.com/NixOS/nixpkgs/issues/351081).

Replacing `libudev0-shim` with `udev` seems to resolve the issue in more recent versions.
