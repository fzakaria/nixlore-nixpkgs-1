From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: remove deprecations after 24.11 branch-off
Date: Sun, 24 Nov 2024 23:27:33 +0000
Message-ID: <358735.c2496322878@nixpkgs.nixlore.dev>
In-Reply-To: <358735@nixpkgs.nixlore.dev>
References: <358735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358735#issuecomment-2496322878
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes, removing the scope is my plan (other than the `cinnamon-common` rename, keeping the `lib.warn` spams a lot right now [like the `gnome` scope](https://github.com/NixOS/nixpkgs/pull/357818)).

Similar to #326687, do you mind also adding e.g. `cinnamon = throw "The `cinnamon` scope has been removed and all packages have been moved to the top-level";` to `pkgs/top-level/aliases.nix`?
