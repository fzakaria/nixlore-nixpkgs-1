From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo: various fixes
Date: Tue, 11 Feb 2025 11:35:15 +0000
Message-ID: <380924.r2608457890@nixpkgs.nixlore.dev>
In-Reply-To: <380924@nixpkgs.nixlore.dev>
References: <380924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380924#pullrequestreview-2608457890
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the first two commits on your branch don't belong here.

Other than that, LGTM.

As I said to @dpausp, we'll probably want to remove the integrity check in the long run (given it's mostly for FTP-style deployments), but I'm perfectly fine with the current solution.
