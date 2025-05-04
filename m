From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluebubbles: init at 1.15.4
Date: Sun, 04 May 2025 21:38:24 +0000
Message-ID: <404147.rc2072720272@nixpkgs.nixlore.dev>
In-Reply-To: <404147.rc2072709536@nixpkgs.nixlore.dev>
References: <404147@nixpkgs.nixlore.dev> <404147.rc2072709536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404147#discussion_r2072720272
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix

Oh okay, I guessed so but since I didn’t see the lib referenced in the derivation, I wondered if it was really needed.

I feel it should be in a separate PR, but I’ll let a more experienced reviewer tell us what to do. Keep it included in a separate commit (as it is currently) until then.
