From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clatd: 1.6 -> 2.0.0
Date: Tue, 11 Feb 2025 12:54:29 +0000
Message-ID: <380624.c2650739953@nixpkgs.nixlore.dev>
In-Reply-To: <380624@nixpkgs.nixlore.dev>
References: <380624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380624#issuecomment-2650739953
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A somewhat standard way is to make the default package version depend on `stateVersion`, like this: https://github.com/NixOS/nixpkgs/blob/55a2b16acfc8c8dae76d2cd63f6a383a60c3a33f/nixos/modules/services/web-apps/netbox.nix#L93-L99
