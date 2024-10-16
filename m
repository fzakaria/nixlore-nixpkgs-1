From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odoo: fix tests and update to 18.0
Date: Wed, 16 Oct 2024 02:44:45 +0000
Message-ID: <346397.c2415611265@nixpkgs.nixlore.dev>
In-Reply-To: <346397@nixpkgs.nixlore.dev>
References: <346397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346397#issuecomment-2415611265
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ready, but the update scripts are duplicated, since the pkgs/by-name doesn't allow accessing files outside the tree. https://github.com/NixOS/nixpkgs/pull/292214
I doubt we want to move these back to all-packages. So I think we have to live with this duplication (all odoo update scripts are the exact same file).

Can everyone test it, try to use odoo18 (if possible older versions too) for a few days and report any breakages here. I hope to get this in before 24.11 freeze. (~ 1 week)
No need to cherry-pick the `furl` commit, it is now in master.

NOTE: odoo15 will be dropped after 24.11 release.
