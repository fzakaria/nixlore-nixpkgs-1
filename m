From: "Biepa" <Biepa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.35.4 -> 0.35.25
Date: Sun, 19 Nov 2023 12:40:35 +0000
Message-ID: <268353.rc1398393001@nixpkgs.nixlore.dev>
In-Reply-To: <268353.rc1398391334@nixpkgs.nixlore.dev>
References: <268353@nixpkgs.nixlore.dev> <268353.rc1398391334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268353#discussion_r1398393001
X-GitHub-Login: Biepa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/anytype/default.nix b/pkgs/applications/misc/anytype/default.nix
> @@ -2,13 +2,13 @@
>  
>  let
>    pname = "anytype";
> -  version = "0.35.4";
> +  version = "0.35.25-beta";

Updating as this is their latest version (I'm a community mod and in contact with the team). It's stable and 0.35.4 is missing quite a few features and fixes. If nothing would speak against it, I would try to keep the master branch (unstable) up to date with their latest release (including beta channel). And for the 23.05 branch I would update it only to their non beta versions.
Let me know of any questions or if I got something wrong with the unstable/stable channel.
