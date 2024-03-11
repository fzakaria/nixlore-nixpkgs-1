From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] yt-dlp: 2023.12.30 -> 2024.3.10
Date: Mon, 11 Mar 2024 19:39:01 +0000
Message-ID: <294938.r1928995702@nixpkgs.nixlore.dev>
In-Reply-To: <294938@nixpkgs.nixlore.dev>
References: <294938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294938#pullrequestreview-1928995702
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review says these fail to build:

* sharedown
* ytmdl
* ytmdl.dist

but they are already broken on the base branch.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
