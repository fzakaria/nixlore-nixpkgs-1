From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] libgit2: 1.8.4 -> 1.9.0 (also pygit2 update)
Date: Thu, 23 Jan 2025 05:03:09 +0000
Message-ID: <373096.c2608862851@nixpkgs.nixlore.dev>
In-Reply-To: <373096@nixpkgs.nixlore.dev>
References: <373096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373096#issuecomment-2608862851
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`snapcraft` was apparently a transient failure. I believe the only remaining regressions are `nix-init` (waiting on https://github.com/nix-community/nix-init/pull/589) and `gitbutler` (waiting on https://github.com/NixOS/nixpkgs/pull/282798), so this should be as ready as it’ll ever be. Upstreaming the `guile-git` changes is pending figuring out what happened to my GitLab account…
