From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 01:50:30 +0000
Message-ID: <350817.rc1814126411@nixpkgs.nixlore.dev>
In-Reply-To: <350817.patch.7fe6b3351aff@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.patch.7fe6b3351aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1814126411
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -59,6 +91,5 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = lib.licenses.gpl2;
>      maintainers = with lib.maintainers; [ AndersonTorres greg ];
> -    platforms = lib.platforms.unix;

Instead of removing it try setting it to `lib.platforms.all`
