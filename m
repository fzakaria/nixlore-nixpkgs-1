From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aspellDicts.*: add licensing information ; aspellDicts.en-science: point sources and homepage to archive.org
Date: Wed, 12 Jun 2024 19:19:35 +0000
Message-ID: <319302.rc1636968639@nixpkgs.nixlore.dev>
In-Reply-To: <319302.rc1636794271@nixpkgs.nixlore.dev>
References: <319302@nixpkgs.nixlore.dev> <319302.rc1636794271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319302#discussion_r1636968639
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
> @@ -801,6 +904,7 @@ in rec {
>      fullName = "Swedish";
>      filename = "aspell";
>      sha256 = "02jwkjhr32kvyibnyzgx3smbnm576jwdzg3avdf6zxwckhy5fw4v";
> +    #meta.license = lib.licenses.lgpl21Only ;

forgot to remove it
