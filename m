From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] raycast: remove `with lib;` from meta; raycast: sort meta; raycast: refactor license in meta; raycast: format with nixfmt-rfc-style; raycast: 1.74.1 -> 1.75.1
Date: Wed, 22 May 2024 17:51:01 +0000
Message-ID: <313685.rc1610414862@nixpkgs.nixlore.dev>
In-Reply-To: <313685.rc1610089020@nixpkgs.nixlore.dev>
References: <313685@nixpkgs.nixlore.dev> <313685.rc1610089020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313685#discussion_r1610414862
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/raycast/default.nix b/pkgs/os-specific/darwin/raycast/default.nix
> @@ -50,7 +50,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Control your tools with a few keystrokes";
>      homepage = "https://raycast.app/";
> -    license = with lib.licenses; [ unfree ];
> +    license = lib.licenses.free;

Sorry that was oversight on my part!
