From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtorrent: 0.9.8-unstable -> 0.10.0
Date: Sun, 29 Sep 2024 22:11:48 +0000
Message-ID: <345364.r2336027240@nixpkgs.nixlore.dev>
In-Reply-To: <345364@nixpkgs.nixlore.dev>
References: <345364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345364#pullrequestreview-2336027240
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You also need to replace the `unstableGitUpdater` with `gitUpdater` or this will be bumped to unstable again soon.
