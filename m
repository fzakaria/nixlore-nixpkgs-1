From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codd: init at 0.1.6
Date: Sun, 01 Sep 2024 00:48:07 +0000
Message-ID: <338660.rc1739942467@nixpkgs.nixlore.dev>
In-Reply-To: <338660@nixpkgs.nixlore.dev>
References: <338660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338660#discussion_r1739942467
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/codd/default.nix b/pkgs/development/tools/database/codd/default.nix

Can we add newlines between the attrs? Much more in line with other packages and makes it easier to read/navigate

Also any changes to this file should be one commit: `codd: init at 0.1.4`
