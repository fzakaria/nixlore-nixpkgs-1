From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_24: 2.24.11 -> 2.24.12
Date: Mon, 27 Jan 2025 18:50:15 +0000
Message-ID: <375820.c2616629132@nixpkgs.nixlore.dev>
In-Reply-To: <375820@nixpkgs.nixlore.dev>
References: <375820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375820#issuecomment-2616629132
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm bisecting the `nixStatic` build failures. They also fail on Hydra for release-24.11!

This package often breaks because something else in nixpkgs breaks dependencies of `nixStatic`. It's quite often broken actually for this reason, so I have reasons to believe not many people actually want to use it.
