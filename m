From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Wed, 28 May 2025 23:43:57 +0000
Message-ID: <411870.rc2112932329@nixpkgs.nixlore.dev>
In-Reply-To: <411870.r2876702009@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev> <411870.r2876702009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#discussion_r2112932329
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -516,6 +516,7 @@ mapAliases ({
>    ptable = throw "ptable has been removed, as it is unmaintained and broken"; # added 2025-05-25
>    pur = throw "pur has been renamed to pkgs.pur"; # added 2021-11-08
>    pushbullet = pushbullet-py; # Added 2022-10-15
> +  pulsar = pulsar-client; # Added 2025-05-28

I don't think this should even exist. https://pypi.org/project/pulsar/ is a different package
