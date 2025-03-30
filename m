From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Sun, 30 Mar 2025 13:43:44 +0000
Message-ID: <391087.c2764570052@nixpkgs.nixlore.dev>
In-Reply-To: <391087@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#issuecomment-2764570052
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see three options:

- combine all uses of nix-env into one workflow
- install packages without fetching the nixpkgs tarball
- cache nix-env result using the GH Actions cache

Option 1 could still lead to failures, but is less likely.
Option 2 is tricky to implement, I think.
Option 3 is probably the easiest fix.
