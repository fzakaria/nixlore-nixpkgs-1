From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.apt: init at 2.8.0
Date: Sat, 24 Aug 2024 16:11:25 +0000
Message-ID: <337023.c2308442797@nixpkgs.nixlore.dev>
In-Reply-To: <337023@nixpkgs.nixlore.dev>
References: <337023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337023#issuecomment-2308442797
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks eval, causing OfBorg to now fail on all PRs based on master.  Please do not merge PRs without waiting for eval checks to pass.

(The commit message is also wrong — it should be `python3.pkgs.apt` or `python3Packages.apt`.)
