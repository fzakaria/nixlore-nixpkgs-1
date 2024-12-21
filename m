From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.7 -> 2.0.2
Date: Sat, 21 Dec 2024 14:00:22 +0000
Message-ID: <358877.rc1894633975@nixpkgs.nixlore.dev>
In-Reply-To: <358877.rc1894633795@nixpkgs.nixlore.dev>
References: <358877@nixpkgs.nixlore.dev> <358877.rc1894633795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358877#discussion_r1894633975
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -10,72 +10,61 @@
> [...]
> +      npm-hash
>        ;
> -    meta = meta-unwrapped;
> -
>    };
>  
> -  sysproxy-hash = "sha256-TEC51s/viqXUoEH9rJev8LdC2uHqefInNcarxeogePk=";
> +  npm-hash = "sha256-zsgZhLC+XUzlCUKKGAJV5MlSpWsoLmAgMwKkmAkAX9Q=";

It's a bug. On my device it is sha256-zsgZhLC+XUzlCUKKGAJV5MlSpWsoLmAgMwKkmAkAX9Q=
