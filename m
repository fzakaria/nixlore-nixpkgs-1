From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-geometry-change: init at 1.5
Date: Sun, 12 Jan 2025 11:40:17 +0000
Message-ID: <373151.rc1912430631@nixpkgs.nixlore.dev>
In-Reply-To: <373151.patch.a34c17f367e8@nixpkgs.nixlore.dev>
References: <373151@nixpkgs.nixlore.dev> <373151.patch.a34c17f367e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373151#discussion_r1912430631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -94,6 +94,7 @@ let
>          koi = self.callPackage ./third-party/koi { };
>          krohnkite = self.callPackage ./third-party/krohnkite { };
>          kzones = self.callPackage ./third-party/kzones { };
> +        kde-geometry-change = self.callPackage ./third-party/kde-geometry-change { };

Please sort this alphabetically
