From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Mon, 08 Jul 2024 22:55:56 +0000
Message-ID: <325562.rc1669419590@nixpkgs.nixlore.dev>
In-Reply-To: <325562.rc1669374642@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev> <325562.rc1669374642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#discussion_r1669419590
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2-bin/package.nix b/pkgs/by-name/pc/pcsx2-bin/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    '';
> +    license = with lib.licenses; [
> +      gpl3Plus
> +      lgpl3Plus
> +    ];
> +    mainProgram = "pcsx2-qt";
> +    maintainers = with lib.maintainers; [
> +      hrdinka

OK, I will remember this
