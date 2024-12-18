From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: support aarch64-darwin
Date: Wed, 18 Dec 2024 21:42:56 +0000
Message-ID: <366184.rc1890872073@nixpkgs.nixlore.dev>
In-Reply-To: <366184.patch.8f33c0d0da82@nixpkgs.nixlore.dev>
References: <366184@nixpkgs.nixlore.dev> <366184.patch.8f33c0d0da82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366184#discussion_r1890872073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/oracle-instantclient/package.nix b/pkgs/by-name/or/oracle-instantclient/package.nix
> @@ -67,18 +70,33 @@ let
> [...]
>          odbc = "sha256-S6+5P4daK/+nXwoHmOkj4DIkHtwdzO5GOkCCI612bRY=";
>        };
> +      aarch64-darwin = {
> +        basic = "1znpm1xkkq7c52nz3vx451q4jn7x6a5dp7jp5lihrxvh71cdpk8v";
> +        sdk = "1fycrzc0l1ayprs7qg344axqarm6swz23zdij70bkdly137dzsix";
> +        sqlplus = "0xnnlzhv0vdih2a0ycx2pd14rx2y73x2fc31rpmvs09il6cs64wj";
> +        tools = "0vp5rpglkscwaaq0w9nbki1icjmpfcq9ws979rv8v9fp0mp943w0";
> +        odbc = "1pfqh0r7gr02zw3icrnf70sim66fasy10my7yps1w976grs14fi7";

Please use SRI hashes
