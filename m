From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] libgit2: 1.8.4 -> 1.9.0 (also pygit2 update)
Date: Tue, 21 Jan 2025 19:58:36 +0000
Message-ID: <373096.c2605620619@nixpkgs.nixlore.dev>
In-Reply-To: <373096@nixpkgs.nixlore.dev>
References: <373096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373096#issuecomment-2605620619
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed to:

* rebase on the merge base of `staging` and `master` for easier testing;
* fix the build on Darwin when using a case‐sensitive build directory;
* fix Nix and Jujutsu.

Will try another review with these fixes; hopefully it’ll be considerably more green.
