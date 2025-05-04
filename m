From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Sun, 04 May 2025 19:52:04 +0000
Message-ID: <403862.r2813550851@nixpkgs.nixlore.dev>
In-Reply-To: <403862@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#pullrequestreview-2813550851
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You still should incorporate this feedback so that any form of tests are run: https://github.com/NixOS/nixpkgs/pull/403862/files#r2072626252
Please resolve all completed conversations so we can see if there is anything outstanding.

You also have to split your commit into two separate ones;
One to add yourself to the maintainer-list à la `maintainer-list: add ivalery111`, and the second one with your new package.

I also recommend adding `passthru.updateScript = nix-update-script { };` to the package so you can receive semi-automated updates.
