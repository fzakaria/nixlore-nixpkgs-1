From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Sat, 20 Jul 2024 14:59:24 +0000
Message-ID: <328247.rc1685462188@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1685462188
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -331,6 +331,11 @@ mapAliases ({
>    notifymuch = throw "notifymuch has been promoted to a top-level attribute name: `pkgs.notifymuch`"; # added 2022-10-02
>    Nuitka = nuitka; # added 2023-02-19
>    ntlm-auth = throw "ntlm-auth has been removed, because it relies on the md4 implementation provided by openssl. Use pyspnego instead.";
> +  openai-triton = triton; # added 2024-07-18
> +  openai-triton-bin = triton-bin; # added 2024-07-18
> +  openai-triton-cuda = triton-cuda; # added 2024-07-18
> +  openai-triton-llvm = triton-llvm; # added 2024-07-18

https://gist.github.com/GrahamcOfBorg/3cb69887e9987cde40ba736ab8ec439a
