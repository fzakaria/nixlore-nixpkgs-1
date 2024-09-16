From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Mon, 16 Sep 2024 12:11:51 +0000
Message-ID: <341596.c2352743096@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2352743096
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about renaming the option into something like `latestCompatibleLtsLinuxPackages` and only let this be a lts release, don't update to non-lts releases?

This option would be nothing like the one I'm suggesting we remove, and also would be completely unnecessary 90+% of the time. If you don't want to manage your kernel version, and are fine with the LTS kernel, you should just *use the default kernel and zfs versions*.
