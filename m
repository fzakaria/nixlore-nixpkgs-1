From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Sat, 21 Sep 2024 01:08:00 +0000
Message-ID: <343383.r2319537760@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#pullrequestreview-2319537760
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

At a glance, `nix-update-script` should work fine here; could you try that? Furthermore, even if it doesn't, please split the package update and the addition of the update script into two separate commits.
