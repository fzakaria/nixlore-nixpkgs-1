From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.libc: break into many small derivations
Date: Tue, 26 Nov 2024 15:58:21 +0000
Message-ID: <359190.rc1858812178@nixpkgs.nixlore.dev>
In-Reply-To: <359190.rc1858809106@nixpkgs.nixlore.dev>
References: <359190@nixpkgs.nixlore.dev> <359190.rc1858809106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359190#discussion_r1858812178
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libgcc.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libgcc.nix

(But this was already in use before the split up, so consider this just a question, not a PR blocker. Stopping using this is indeed an orthogonal change best left for a future PR.)
