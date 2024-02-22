From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpl: 1.10 -> 1.15.5
Date: Thu, 22 Feb 2024 13:00:40 +0000
Message-ID: <290482.rc1499207069@nixpkgs.nixlore.dev>
In-Reply-To: <290482.patch.afc0e00116da@nixpkgs.nixlore.dev>
References: <290482@nixpkgs.nixlore.dev> <290482.patch.afc0e00116da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290482#discussion_r1499207069
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rpl/default.nix b/pkgs/tools/text/rpl/default.nix
> @@ -1,38 +1,48 @@
> [...]
> -
>    meta = with lib; {
>      description = "Replace strings in files";
> -    homepage    = "https://github.com/rrthomas/rpl";
> -    license     = licenses.gpl2;
> +    homepage = "https://github.com/rrthomas/rpl";
> +    license = licenses.gpl2;
>      maintainers = with maintainers; [ teto ];

do you want to set yourself as maintainer ? I dont use it anymore
