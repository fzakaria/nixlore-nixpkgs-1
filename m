From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: fix wayland option
Date: Tue, 16 Jul 2024 13:45:09 +0000
Message-ID: <317457.c2230935531@nixpkgs.nixlore.dev>
In-Reply-To: <317457@nixpkgs.nixlore.dev>
References: <317457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317457#issuecomment-2230935531
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was there a race condition between this PR and commit 7f447ce0f88323cc61ce43e538a62379baa2b608 (by @michaelBelsanti)? The latter removed the `mkIf` that was referencing the (at the time of the commit non-existent) `wayland` option. Shortly after, this PR introduced the option, which now is not used at all in the current `master` branch.
