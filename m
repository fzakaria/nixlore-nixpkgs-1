From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add `nostrictaliasing` hardening flag support
Date: Sun, 06 Apr 2025 22:19:42 +0000
Message-ID: <396541.c2781699881@nixpkgs.nixlore.dev>
In-Reply-To: <396541@nixpkgs.nixlore.dev>
References: <396541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396541#issuecomment-2781699881
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's clearly not enough to stop it being enabled by default in the kernel - you're welcome to do your own investigation of course. Remember, this PR is not _enabling_ this hardening flag, it's simply making it available for those with higher security needs (who can enable it by default through a custom packageset like `pkgsExtraHardening`). Or people who want to experiment with it.
