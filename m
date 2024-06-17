From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rfeed, python312Packages.rfeed: init at 1.1.1
Date: Mon, 17 Jun 2024 06:39:08 +0000
Message-ID: <315113.rc1642255072@nixpkgs.nixlore.dev>
In-Reply-To: <315113.rc1637416352@nixpkgs.nixlore.dev>
References: <315113@nixpkgs.nixlore.dev> <315113.rc1637416352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315113#discussion_r1642255072
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfeed/default.nix b/pkgs/development/python-modules/rfeed/default.nix

It's a rather small package but it provides a nice API that I'm personally using. As far as I'm aware it hasn't been updated because no changes have needed to be made, which is kinda the idea when it comes to software. It doesn't do any networking itself so there are no possible security vulnerabilities there.
