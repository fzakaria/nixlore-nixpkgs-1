From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nextcloud: add maintainer team, update docs about maintainership of apps
Date: Tue, 25 Mar 2025 12:50:13 +0000
Message-ID: <393069.rc2012022797@nixpkgs.nixlore.dev>
In-Reply-To: <393069.patch.d3110c953251@nixpkgs.nixlore.dev>
References: <393069@nixpkgs.nixlore.dev> <393069.patch.d3110c953251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393069#discussion_r2012022797
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -44,13 +44,7 @@ let
>          changelog = "https://nextcloud.com/changelog/#${lib.replaceStrings [ "." ] [ "-" ] version}";
>          description = "Sharing solution for files, calendars, contacts and more";
>          homepage = "https://nextcloud.com";
> -        maintainers = with lib.maintainers; [
> -          schneefux
> -          bachp
> -          globin

@globin @schneefux since I don't recall you doing NC maintenance in the past years(?), I didn't add you to the team. If you want to be part of regardless, let me know.
