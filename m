From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mac-location-scraper: init at 1.2.0
Date: Fri, 30 May 2025 20:54:06 +0000
Message-ID: <412438.r2882491739@nixpkgs.nixlore.dev>
In-Reply-To: <412438@nixpkgs.nixlore.dev>
References: <412438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412438#pullrequestreview-2882491739
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, unfortunately python2 has reach end of life back in 2020. Moreover, upstream has not been updated for the past 7 years which more than enough for a package to be removed from nixpkgs. There are also been multiple prs to remove leftover python 2 packages.

I am in regret to inform you that this package cannot be added, at least in the current state.
