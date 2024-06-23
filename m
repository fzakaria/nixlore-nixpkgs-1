From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: darwin support, add maintainer
Date: Sun, 23 Jun 2024 17:02:21 +0000
Message-ID: <320122.c2185155459@nixpkgs.nixlore.dev>
In-Reply-To: <320122@nixpkgs.nixlore.dev>
References: <320122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320122#issuecomment-2185155459
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a good point - my gut tells me this should only be declared as a `x86_64-darwin` derivation, and then `aarch64-darwin` can download this anyway by using Nix config / extra platforms.

I agree. There’s nothing about this app that is `aarch64-darwin` (currently); it just so happens that all `aarch64-darwin` machines support software that lets them run `x86_64-darwin` software.
