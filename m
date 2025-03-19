From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] default-crate-overrides: proc-macro-crate: fix build for 3.3.0
Date: Wed, 19 Mar 2025 11:29:36 +0000
Message-ID: <390222.r2698055958@nixpkgs.nixlore.dev>
In-Reply-To: <390222@nixpkgs.nixlore.dev>
References: <390222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390222#pullrequestreview-2698055958
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on a crate2nix codebase that indeed failed to build after updating proc-macro-crate to 3.3.0. Fixed with this PR, thanks!

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
