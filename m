From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsh-completions: add licenses
Date: Wed, 22 May 2024 20:03:56 +0000
Message-ID: <313769.rc1610578470@nixpkgs.nixlore.dev>
In-Reply-To: <313769.patch.15718cc856f7@nixpkgs.nixlore.dev>
References: <313769@nixpkgs.nixlore.dev> <313769.patch.15718cc856f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313769#discussion_r1610578470
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1261,11 +1261,21 @@ in mkLicense lset) ({
>      fullName = "xinetd License";
>    };
>  
> +  xskat = {

Split this transposition to its own commit.
