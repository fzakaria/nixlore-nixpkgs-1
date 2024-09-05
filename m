From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Thu, 05 Sep 2024 13:03:34 +0000
Message-ID: <339787.rc1745500311@nixpkgs.nixlore.dev>
In-Reply-To: <339787.patch.29449deaf781@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev> <339787.patch.29449deaf781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#discussion_r1745500311
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unl0kr/package.nix b/pkgs/by-name/un/unl0kr/package.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>      mainProgram = "unl0kr";
>      homepage = "https://gitlab.com/cherrypicker/unl0kr";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ tomfitzhenry ];
> +    maintainers = with maintainers; [ hustlerone ];

Same as above.
