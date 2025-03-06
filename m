From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lavalink: init at 4.0.8; nixos/lavalink: init
Date: Thu, 06 Mar 2025 02:33:48 +0000
Message-ID: <344687.rc1982590531@nixpkgs.nixlore.dev>
In-Reply-To: <344687.rc1982589015@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev> <344687.rc1982589015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687#discussion_r1982590531
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24211,6 +24211,10 @@ with pkgs;
>  
>    rdkafka = callPackage ../development/libraries/rdkafka { };
>  
> +  lavalink = callPackage ../by-name/la/lavalink/package.nix {
> +    jdk = zulu17;
> +  };
> +

and also the user can override the jdk via 
```
lavalink.override {
    jdk = zulu17;
}
```
