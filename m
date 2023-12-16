From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] urlview: drop
Date: Sat, 16 Dec 2023 16:56:04 +0000
Message-ID: <274280.rc1428860694@nixpkgs.nixlore.dev>
In-Reply-To: <274280.rc1428853698@nixpkgs.nixlore.dev>
References: <274280@nixpkgs.nixlore.dev> <274280.rc1428853698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274280#discussion_r1428860694
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -963,6 +963,10 @@ mapAliases ({
>    unifi-poller = unpoller; # Added 2022-11-24
>    unifiStable = unifi6; # Added 2020-12-28
>    untrunc = untrunc-anthwlock; # Added 2021-02-01
> +  urlview = throw ''
> +    'urlview' has been dropped because it's unmaintained.
> +    Consider switching to an alternative such as `pkgs.extract_url` or `pkgs.urlscan`.
> +  ''; # Added 2023-12-14

I think it's a very bad idea to do that, especially without a very clear warning sign (yes, a maintainer script is referenced, but it doesn't tell me how it deals with this file and I won't dig into that now ;-) )
