From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Cleanup old deprecation warnings
Date: Tue, 25 Jun 2024 11:58:31 +0000
Message-ID: <317397.rc1652670559@nixpkgs.nixlore.dev>
In-Reply-To: <317397.rc1628472782@nixpkgs.nixlore.dev>
References: <317397@nixpkgs.nixlore.dev> <317397.rc1628472782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317397#discussion_r1652670559
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -869,18 +869,18 @@ mapAliases ({
>    netbox_3_3 = throw "netbox 3.3 series has been removed as it was EOL"; # Added 2023-09-02
>    netbox_3_5 = throw "netbox 3.5 series has been removed as it was EOL"; # Added 2024-01-22
>    netease-music-tui = throw "netease-music-tui has been removed due to unmaintained by upstream and broken functionality"; # Added 2024-03-03
> -  nextcloud26 = throw ''
> -    Nextcloud v26 has been removed from `nixpkgs` as the support for is dropped
> -    by upstream in 2024-04. Please upgrade to at least Nextcloud v27 by declaring
> +  nextcloud27 = throw ''

Uhm, I think I confused the nextcloud EOL with the EOL date from a different software, apologies!

Will file a PR that removes it on master now and updates it (still marking it as eol) along with the other updates on 24.05.
