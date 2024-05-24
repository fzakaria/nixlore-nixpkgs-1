From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Fri, 24 May 2024 13:26:22 +0000
Message-ID: <314248.rc1613485371@nixpkgs.nixlore.dev>
In-Reply-To: <314248.rc1613257502@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.rc1613257502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1613485371
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6855,6 +6855,17 @@ with pkgs;
>  
>      mozc = callPackage ../tools/inputmethods/ibus-engines/ibus-mozc { };
>  
> +    mozc-ut = callPackage ../tools/inputmethods/ibus-engines/ibus-mozc { dictionaries = [

I am not sure if this is compelling but the current default value of `dictionaries` matches [upstream](https://github.com/utuhiro78/merge-ut-dictionaries?tab=readme-ov-file#build)'s default.

- mozcdic-ut-jawiki -> jawiki
- mozcdic-ut-personal-names -> personal_names
- mozcdic-ut-place-names -> place_names
- mozcdic-ut-sudachidict -> sudachidict
