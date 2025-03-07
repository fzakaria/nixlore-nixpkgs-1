From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud31Packages.apps.recognize: various cleanups and improvements
Date: Fri, 07 Mar 2025 17:44:53 +0000
Message-ID: <387961.r2667936453@nixpkgs.nixlore.dev>
In-Reply-To: <387961@nixpkgs.nixlore.dev>
References: <387961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387961#pullrequestreview-2667936453
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If we drop 28, the replacement can be simplified, the replaces of `getAppValue` can be removed. I already did this in https://github.com/NixOS/nixpkgs/pull/379109/commits/12e168a1e43c7dd879f9219e4c83d8fdd49aa775 from #379109 . 

Could you cherry-pick (or just redo) the deletions from that commit?
