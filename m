From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Sun, 15 Sep 2024 19:37:53 +0000
Message-ID: <341596.c2351764700@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2351764700
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Naming it zfs_master instead would be much clearer IMO

Actually, it wouldn't. The zfs_unstable package is either pointed at the latest release, or the staging branch for the next release, whichever is newest. It should not be pulling from master, as I understand it upstream only verifies their test suite against release/staging branches.
