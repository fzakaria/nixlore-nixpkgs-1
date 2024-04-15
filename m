From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ombi: add baseUrl option
Date: Mon, 15 Apr 2024 14:17:30 +0000
Message-ID: <284311.r2001249887@nixpkgs.nixlore.dev>
In-Reply-To: <284311@nixpkgs.nixlore.dev>
References: <284311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284311#pullrequestreview-2001249887
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for the contribution! Please rebase to drop the merge commit, as well as to drop the mdDoc removal commit (this was handled treewide). (Of course, the new option shouldn't use lib.mdDoc either, as it was removed from nixpkgs.)

Otherwise the changes look good and I'll be happy to merge afterwards.
