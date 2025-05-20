From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] temurin-{,jre-}bin-23: drop, open{jdk,jfx}23: drop
Date: Tue, 20 May 2025 06:10:00 +0000
Message-ID: <403247.rc2097004759@nixpkgs.nixlore.dev>
In-Reply-To: <403247.patch.cfafc746eaf5@nixpkgs.nixlore.dev>
References: <403247@nixpkgs.nixlore.dev> <403247.patch.cfafc746eaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403247#discussion_r2097004759
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13024,7 +13015,7 @@ with pkgs;
>    jabref = callPackage ../applications/office/jabref {
>      jdk = jdk21.override {

Combining JDK 21 and OpenJFX 24 seems a bit sketchy. But it previously combined JDK 21 and OpenJFX 23, so this upgrade can't make it worse.
