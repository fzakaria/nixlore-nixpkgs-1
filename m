From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Tue, 08 Oct 2024 18:32:40 +0000
Message-ID: <342633.rc1792332965@nixpkgs.nixlore.dev>
In-Reply-To: <342633.rc1765560825@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev> <342633.rc1765560825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#discussion_r1792332965
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -517,4 +517,37 @@ rec {
>      '') {};
>    };
>  
> +  xml = {}: json {} // {

ping @infinisil
