From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Mon, 12 Feb 2024 00:29:32 +0000
Message-ID: <284507.r1874464605@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#pullrequestreview-1874464605
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This went through many rounds of review now, and through many edits from the author. A few polishes maybe remain to be made but otherwise it seems like this PR does (in principle) address the current issue with nvidia in docker/podman/containerd. I think we should merge during this week and start testing the new module more broadly.

I'd love to see maintainers involved with containers more deeply to review this PR before it's merged, but imo this shouldn't be a blocker (it's better that nixos-unstable move in short/fast iterations)

@aaronmondal's PR should probably be merged first and this one rebased, AFAIU one cherry-picks from the other?
