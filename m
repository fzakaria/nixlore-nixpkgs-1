From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: 73.2 -> 74.2
Date: Sun, 02 Jun 2024 12:12:15 +0000
Message-ID: <290509.rc1623397443@nixpkgs.nixlore.dev>
In-Reply-To: <290509.patch.af63e5d21b2b@nixpkgs.nixlore.dev>
References: <290509@nixpkgs.nixlore.dev> <290509.patch.af63e5d21b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290509#discussion_r1623397443
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21447,7 +21447,7 @@ with pkgs;
>      icu74
>    ;
>  
> -  icu = icu73;
> +  icu = icu74;

A mere change of defaults? Well, let's wait ofBorg then.
