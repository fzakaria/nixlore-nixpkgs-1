From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.7 -> 2.0.2
Date: Sat, 21 Dec 2024 14:20:58 +0000
Message-ID: <358877.rc1894636797@nixpkgs.nixlore.dev>
In-Reply-To: <358877.rc1894633795@nixpkgs.nixlore.dev>
References: <358877@nixpkgs.nixlore.dev> <358877.rc1894633795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358877#discussion_r1894636797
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

@thiagokokada Look at ofborg. It build the pnpm-deps and it's OK.

![image](https://github.com/user-attachments/assets/92403a82-e922-428d-9a5c-fe4c14c5f8b7)


Also @HHR2020 has built successfully.
