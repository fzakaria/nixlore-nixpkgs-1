From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] yq-go: 4.40.1 -> 4.40.4
Date: Fri, 08 Dec 2023 13:41:13 +0000
Message-ID: <272879.c1847182262@nixpkgs.nixlore.dev>
In-Reply-To: <272879@nixpkgs.nixlore.dev>
References: <272879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272879#issuecomment-1847182262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `v4.40.1` release was marked as [pre-release](https://github.com/mikefarah/yq/releases/tag/v4.40.1)

We seem to have missed that in #266545 . Maybe it was only marked as prerelease after the bot created the PR? I do not know.

> should not have gone to the stable `nixos-23.11` channel. 

It was merged before the branch off

> It's unfortunate that upstream doesn't follow semver.

They bumped the minor version for a bigger change but there is no tag for 4.40.0 for whatever reason, only 4.40.1.
