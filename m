From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers: remove myself
Date: Tue, 02 Jul 2024 19:00:07 +0000
Message-ID: <324101.rc1663023143@nixpkgs.nixlore.dev>
In-Reply-To: <324101.rc1663007592@nixpkgs.nixlore.dev>
References: <324101@nixpkgs.nixlore.dev> <324101.rc1663007592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324101#discussion_r1663023143
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -343,7 +343,7 @@ in {
>  
>      dddvb = callPackage ../os-specific/linux/dddvb { };
>  
> -    decklink = callPackage ../os-specific/linux/decklink { };
> +    decklink = throw "The decklink kernel module has been removed due to being unmaintained"; # Module removed on 2024-07-02

@hsjobeki consider next time sending a PR to bring back a package rather than taking this approach in such PRs. This is a matter of respect.
