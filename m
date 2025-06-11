From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jikespg: drop
Date: Wed, 11 Jun 2025 19:41:43 +0000
Message-ID: <415687.rc2140934787@nixpkgs.nixlore.dev>
In-Reply-To: <415687.rc2140929498@nixpkgs.nixlore.dev>
References: <415687@nixpkgs.nixlore.dev> <415687.rc2140929498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415687#discussion_r2140934787
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -938,6 +938,7 @@ mapAliases {
>    javacard-devkit = throw "javacard-devkit was dropped due to having a dependency on the Oracle JDK, as well as being several years out-of-date."; # Added 2024-11-01
>    jd-cli = throw "jd-cli has been removed due to upstream being unmaintained since 2019. Other Java decompilers in Nixpkgs include bytecode-viewer (GUI), cfr (CLI), and procyon (CLI)."; # Added 2024-10-30
>    jd-gui = throw "jd-gui has been removed due to a dependency on the dead JCenter Bintray. Other Java decompilers in Nixpkgs include bytecode-viewer (GUI), cfr (CLI), and procyon (CLI)."; # Added 2024-10-30
> +  jikespg = throw "'jikespg' has been removed due to of maintenance upstream."; # Added 2025-06-10

Will fix it tomorrow... I shouldn't check PR when I'm sleepy.
