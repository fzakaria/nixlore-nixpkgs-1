From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] phosh: 0.39.0 -> 0.41.0, feedbackd: 0.2.0 -> 0.4.1, squeekboard: 1.38.0 -> 1.41.0, gmobile: init at 0.2.1
Date: Mon, 19 Aug 2024 19:13:21 +0000
Message-ID: <329938.c2297262429@nixpkgs.nixlore.dev>
In-Reply-To: <329938@nixpkgs.nixlore.dev>
References: <329938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329938#issuecomment-2297262429
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding code similar to `"-Dtests=${lib.boolToString finalAttrs.finalPackage.doCheck}"` in  `pkgs/applications/window-managers/phosh/default.nix` works. @donovanglover could you please add the analogous code?

How about converting some of the `rec` to `finalAttrs` or is that outside the scope of this PR?
