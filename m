From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-ce: init at 7.0.12
Date: Wed, 14 Aug 2024 12:21:52 +0000
Message-ID: <333623.rc1716828062@nixpkgs.nixlore.dev>
In-Reply-To: <333623.rc1715061585@nixpkgs.nixlore.dev>
References: <333623@nixpkgs.nixlore.dev> <333623.rc1715061585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333623#discussion_r1716828062
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-ce-bin/package.nix b/pkgs/by-name/mo/mongodb-ce-bin/package.nix

Alright. No matter which decision we take, one of you two would have been disappointed anyway.

Therefore, I decided to remove the `-bin` prefix and move on. I also added a `longDescription` to the package, mentioning that this is the pre-compiled binary version.
