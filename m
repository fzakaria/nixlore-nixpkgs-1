From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: fix typo
Date: Mon, 11 Dec 2023 13:53:50 +0000
Message-ID: <273545.rc1422498967@nixpkgs.nixlore.dev>
In-Reply-To: <273545.rc1422497361@nixpkgs.nixlore.dev>
References: <273545@nixpkgs.nixlore.dev> <273545.rc1422497361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273545#discussion_r1422498967
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -53,7 +53,7 @@ in {
>            desktop = mkOption {
>              type = types.nullOr types.path;
>              default = null;
> -            description = lib.mkDoc ".desktop file to modify. Only necessary if it uses the absolute path to the executable.";
> +            description = lib.mdDoc ".desktop file to modify. Only necessary if it uses the absolute path to the executable.";

Yes, but it is used everywhere in this file. Maybe I should remove all of them?
