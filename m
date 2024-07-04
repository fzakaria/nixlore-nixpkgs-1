From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: remove vrthra, cpages and lovek323 from meta.maintainers
Date: Thu, 04 Jul 2024 12:37:19 +0000
Message-ID: <324539.rc1665652122@nixpkgs.nixlore.dev>
In-Reply-To: <324539.patch.6ec7cc37375f@nixpkgs.nixlore.dev>
References: <324539@nixpkgs.nixlore.dev> <324539.patch.6ec7cc37375f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324539#discussion_r1665652122
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.0.nix b/pkgs/development/interpreters/guile/2.0.nix
> @@ -152,7 +152,7 @@ builder rec {
>          processing.
>        '';
>      license = licenses.lgpl3Plus;
> -    maintainers = with maintainers; [ ludo lovek323 vrthra ];

`lovek323` removed by mistake?
