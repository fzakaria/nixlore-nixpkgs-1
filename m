From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: add darwin version
Date: Wed, 08 Jan 2025 01:39:40 +0000
Message-ID: <371984.c2576538911@nixpkgs.nixlore.dev>
In-Reply-To: <371984@nixpkgs.nixlore.dev>
References: <371984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371984#issuecomment-2576538911
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not fix the fundamental problem that the Ghostty app is a signed binary release and thus we can't apply any patches in case of a critical security vulnerability and has an auto-updater that can't be disabled. Until Ghostty can be fully built from source on nix-darwin I don't think that this has a place here.
