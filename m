From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Fri, 09 Feb 2024 21:14:28 +0000
Message-ID: <285177.rc1484809647@nixpkgs.nixlore.dev>
In-Reply-To: <285177.rc1484628801@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.rc1484628801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1484809647
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbgcode/package.nix b/pkgs/by-name/li/libbgcode/package.nix
> @@ -36,5 +36,6 @@ stdenv.mkDerivation {
>      description = "Prusa Block & Binary G-code reader / writer / converter";
>      license = licenses.agpl3Only;
>      maintainers = with maintainers; [ lach ];
> +    platforms = platforms.unix;

😕 Where did chat come from? I must have accidentally picked this when rebasing.
