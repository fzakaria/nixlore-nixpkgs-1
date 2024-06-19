From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: 26.1.3 -> 26.1.9
Date: Wed, 19 Jun 2024 09:00:00 +0000
Message-ID: <320861.rc1645736580@nixpkgs.nixlore.dev>
In-Reply-To: <320861.rc1645252003@nixpkgs.nixlore.dev>
References: <320861@nixpkgs.nixlore.dev> <320861.rc1645252003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320861#discussion_r1645736580
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix

The problem is that the patch isn't for `butler` itself, but for one of its dependencies (`dmcunrar-go`).
