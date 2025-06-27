From: "toyboot4e" <toyboot4e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] online-judge-verify-helper: init at 5.6.0
Date: Fri, 27 Jun 2025 17:54:59 +0000
Message-ID: <420544.rc2172564705@nixpkgs.nixlore.dev>
In-Reply-To: <420544.rc2172211797@nixpkgs.nixlore.dev>
References: <420544@nixpkgs.nixlore.dev> <420544.rc2172211797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420544#discussion_r2172564705
X-GitHub-Login: toyboot4e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

~~Sorry, should we add an entry to `pkgs/top-level/python-packages.nix` while there's `pkgs/by-name/on/online-judge-verify-helper` after all?~~

Never mind, just reverted to the initial state. I didn't know "pending" state of comments..
