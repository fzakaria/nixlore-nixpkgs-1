From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sun, 14 Jul 2024 13:57:15 +0000
Message-ID: <327114.rc1677140851@nixpkgs.nixlore.dev>
In-Reply-To: <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1677140851
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1820,7 +1857,7 @@ rec {
>  
>      ```nix
>      getBin pkgs.openssl
> -    => "/nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r"
> +    => "/nix/store/00000000000000000000000000000000-openssl-1.0.1r"

Is it OK the other docstrings include legit hashes?
