From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_wpsoffice-cn_11.1.0.11723_=E2=86=92_12.1.0.?= =?utf-8?q?17885?=
Date: Wed, 18 Sep 2024 11:37:25 +0000
Message-ID: <342772.c2358233400@nixpkgs.nixlore.dev>
In-Reply-To: <342772@nixpkgs.nixlore.dev>
References: <342772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342772#issuecomment-2358233400
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `wpsoffice` (global variant) has not yet updated to 12. See [here](https://www.wps.com/office/linux/).
As 12 has major changes of dependencies and `wpsoffice-cn` shares the same nix file with `wpsoffice`, I would prefer to stay at 11 for a while until `wpsoffice` is bumped to 12.
