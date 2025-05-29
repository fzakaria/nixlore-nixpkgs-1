From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Thu, 29 May 2025 00:14:52 +0000
Message-ID: <411870.rc2112954381@nixpkgs.nixlore.dev>
In-Reply-To: <411870.rc2112932329@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev> <411870.rc2112932329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#discussion_r2112954381
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -516,6 +516,7 @@ mapAliases ({
>    ptable = throw "ptable has been removed, as it is unmaintained and broken"; # added 2025-05-25
>    pur = throw "pur has been renamed to pkgs.pur"; # added 2021-11-08
>    pushbullet = pushbullet-py; # Added 2022-10-15
> +  pulsar = pulsar-client; # Added 2025-05-28

Sounds good. Dropped.
