From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Mon, 16 Sep 2024 10:05:00 +0000
Message-ID: <341596.c2352491413@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2352491413
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about renaming the option into something like `latestCompatibleLtsLinuxPackages` and only let this be a lts release, don't update to non-lts releases? Then zfs users (like) me had a way to manage their kernel version to be compatible with zfs, don't have to deal with downgraded and also don't need to pin the kernel. I am strongly against removing this option of managing the kernel version without adding an alternative (e.g. the one I've proposed.)
