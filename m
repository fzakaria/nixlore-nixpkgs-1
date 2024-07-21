From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cope: init at 0-unstable-2024-03-27
Date: Sun, 21 Jul 2024 19:47:01 +0000
Message-ID: <304918.r2190389420@nixpkgs.nixlore.dev>
In-Reply-To: <304918@nixpkgs.nixlore.dev>
References: <304918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304918#pullrequestreview-2190389420
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that any top-level package should be added by the legacy folder hirarchy, but instead via `by-name`, as that is what all the legacy hirarchy packages will be moved to eventially.

So please move the package definition to `pkgs/by-name/co/cope/package.nix`
