From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squid: 6.13 -> 7.0.1
Date: Mon, 03 Mar 2025 20:09:20 +0000
Message-ID: <384972.c2695429861@nixpkgs.nixlore.dev>
In-Reply-To: <384972@nixpkgs.nixlore.dev>
References: <384972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384972#issuecomment-2695429861
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR should now be ready, the nixos checks and builds pass. The last changes were to fix some warnings in the NixOS tests.

@7c6f434c, a review would be appreciated. This bump might need a release note, because it contained at least two breaking changes (yanked ESI support and no more squidclient cli).
