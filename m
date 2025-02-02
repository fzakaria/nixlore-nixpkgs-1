From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moonlight: init at 1.3.9; discord: added option to inject moonlight client mod; maintainers: add ilys
Date: Sun, 02 Feb 2025 03:33:45 +0000
Message-ID: <378711.rc1938391533@nixpkgs.nixlore.dev>
In-Reply-To: <378711.patch.ab3bdb072013@nixpkgs.nixlore.dev>
References: <378711@nixpkgs.nixlore.dev> <378711.patch.ab3bdb072013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378711#discussion_r1938391533
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  meta = with lib; {
> +    description = "Yet another Discord mod, focused on providing a decent user and developer experience";
> +    longDescription = ''
> +      Moonlight is a ***passion project***—yet another Discord client mod—focused on providing a decent user
> +      and developer experience. Heavily inspired by hh3 (a private client mod) and the projects before it, namely EndPwn.
> +      All core code is original or used with permission from their respective authors where not copyleft.
> +    '';
> +    homepage = "https://moonlight-mod.github.io";

consider adding changelog if one exists?
