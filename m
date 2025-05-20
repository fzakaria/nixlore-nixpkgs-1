From: "alienzj" <alienzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lan-mouse: No desktop file
Date: Tue, 20 May 2025 08:53:55 +0000
Message-ID: <408998.c2893530844@nixpkgs.nixlore.dev>
In-Reply-To: <408998@nixpkgs.nixlore.dev>
References: <408998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408998#issuecomment-2893530844
X-GitHub-Login: alienzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appears to be a working solution in the project's Nix file: https://github.com/feschber/lan-mouse/blob/main/nix/default.nix#L48, though it hasn't been added to `nixpkgs` yet.
