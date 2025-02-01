From: "gmile" <gmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sonarr
Date: Sat, 01 Feb 2025 21:26:19 +0000
Message-ID: <360592.c2629121100@nixpkgs.nixlore.dev>
In-Reply-To: <360592@nixpkgs.nixlore.dev>
References: <360592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360592#issuecomment-2629121100
X-GitHub-Login: gmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am only NixOS beginner, so asking out of curiosity: should it not be possible to use nix language to override the source of sonarr - to point it the latest sha on GitHub? So that the latest version of Sonarr is pulled and built on the fly, while evaluation the configuration 🤔 (ofc one would need to accept that the un-released Sonarr may be unstable)
