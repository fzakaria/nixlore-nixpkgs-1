From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-ce: init at 7.0.12
Date: Tue, 13 Aug 2024 10:46:30 +0000
Message-ID: <333623.rc1715081858@nixpkgs.nixlore.dev>
In-Reply-To: <333623.rc1715061585@nixpkgs.nixlore.dev>
References: <333623@nixpkgs.nixlore.dev> <333623.rc1715061585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333623#discussion_r1715081858
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-ce-bin/package.nix b/pkgs/by-name/mo/mongodb-ce-bin/package.nix

This is basically the `-bin` for `mongodb`. `mongodb-bin` would also be acceptable but it is effectively a binary package for something we do also package (albeit not this version, yet).
