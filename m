From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove linuxPackages.zfs alias
Date: Fri, 24 Jan 2025 22:31:09 +0000
Message-ID: <376115.r2573711253@nixpkgs.nixlore.dev>
In-Reply-To: <376115@nixpkgs.nixlore.dev>
References: <376115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376115#pullrequestreview-2573711253
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the versioned `zfs_X_Y` was introduced in fall 2023 when ZFS was released despite a major regression leading to corrupted zpools. AFAIK the issues have been fixed since. So I'm not sure if we want to keep it that way or go back to a single `zfs` package in the future.

In other words, I'd be curious what @adamcstephens thinks :)
