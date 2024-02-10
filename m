From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minesweep-rs: disable r-ryantm auto update
Date: Sat, 10 Feb 2024 14:00:23 +0000
Message-ID: <287201.c1937014623@nixpkgs.nixlore.dev>
In-Reply-To: <287201@nixpkgs.nixlore.dev>
References: <287201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287201#issuecomment-1937014623
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set all dependency update commit messages to be `chore(deps)`, which should prevent any releases from dependency updates (https://github.com/cpcloud/minesweep-rs/blob/main/.github/renovate.json#L8-L10)
