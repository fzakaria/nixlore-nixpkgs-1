From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Wed, 02 Apr 2025 08:54:56 +0000
Message-ID: <375774.c2771879881@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#issuecomment-2771879881
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after digging, only the Gui tests are failing, and only with nix-build. If I do the `runPhase phase` directly in a nix-shell, they pass correctly. They are not even enabled by default, so I think we should safely ignore those failures.

This is ready to merge.
