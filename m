From: "ndrwstn" <ndrwstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 5.28.1 -> 5.35.0
Date: Sun, 25 May 2025 02:30:06 +0000
Message-ID: <410675.rc2106066071@nixpkgs.nixlore.dev>
In-Reply-To: <410675.rc2106060915@nixpkgs.nixlore.dev>
References: <410675@nixpkgs.nixlore.dev> <410675.rc2106060915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410675#discussion_r2106066071
X-GitHub-Login: ndrwstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
> @@ -21,55 +21,22 @@

I fixed that; I also tried to build it on a nixos laptop and realized it didn't create a desktop item. I'm working on that now. I'll ping you when I think it's ready for another review again. Thanks.
