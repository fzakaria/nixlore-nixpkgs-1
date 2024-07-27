From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex-bin: init at 1.35.4
Date: Sat, 27 Jul 2024 00:43:29 +0000
Message-ID: <330284.c2253680697@nixpkgs.nixlore.dev>
In-Reply-To: <330284@nixpkgs.nixlore.dev>
References: <330284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330284#issuecomment-2253680697
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is irrelevant, but a little nit: please use `lib.platforms.unix` or even `lib.platforms.all` rather than `platforms.linux ++ platforms.darwin`. There’s usually no reason to disenfranchise our FreeBSD‐using friends for a source build.

A PR would be much better for collaboration as we’d have access to the review tools.
