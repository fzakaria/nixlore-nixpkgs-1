From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 07 Mar 2024 13:05:49 +0000
Message-ID: <281192.c1983467596@nixpkgs.nixlore.dev>
In-Reply-To: <281192@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#issuecomment-1983467596
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg was [failing to build `nix`](https://gist.github.com/GrahamcOfBorg/971966c888a406ac81d01304eb084591) (which I think is unrelated), so I've rebased this on top of `master` (`nixpkgs-unstable`, to be exact) and let's see if it works now.

EDIT: Seems to still be failing (but a different error now), so I'll wait for someone else's opinion.
