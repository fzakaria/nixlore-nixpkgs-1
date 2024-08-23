From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oama: init at 0.14
Date: Fri, 23 Aug 2024 21:42:22 +0000
Message-ID: <335989.c2307847155@nixpkgs.nixlore.dev>
In-Reply-To: <335989@nixpkgs.nixlore.dev>
References: <335989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335989#issuecomment-2307847155
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an update script and used it to regenerate the `generated-package.nix` file.  The formatting PR check is complaining about the generated file because I am not running the output of `cabal2nix` through the formatter in the update script, based on @maralorn's earlier comment.
> However for cabal2nix generated files I think we should figure out how to opt-out of filtering.
