From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clamsmtp: drop
Date: Sat, 17 May 2025 19:34:18 +0000
Message-ID: <408043.rc2094194843@nixpkgs.nixlore.dev>
In-Reply-To: <408043.patch.7238d0553f3f@nixpkgs.nixlore.dev>
References: <408043@nixpkgs.nixlore.dev> <408043.patch.7238d0553f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408043#discussion_r2094194843
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clamsmtp/package.nix b/pkgs/by-name/cl/clamsmtp/package.nix
> @@ -1,27 +0,0 @@
> -{

don't forget a throw in `aliases.nix`
