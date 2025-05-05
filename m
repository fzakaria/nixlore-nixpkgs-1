From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich
Date: Mon, 05 May 2025 11:04:42 +0000
Message-ID: <404089.c2850644010@nixpkgs.nixlore.dev>
In-Reply-To: <404089@nixpkgs.nixlore.dev>
References: <404089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404089#issuecomment-2850644010
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many packages use esbuild from Nixpkgs and set an env var. We could do this for Immich, too, though it might require adjustments to our update script.
