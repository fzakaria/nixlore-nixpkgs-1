From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: add text-to-speech
Date: Thu, 18 Jan 2024 09:48:04 +0000
Message-ID: <281258.rc1457187905@nixpkgs.nixlore.dev>
In-Reply-To: <281258.patch.3eb1022a976d@nixpkgs.nixlore.dev>
References: <281258@nixpkgs.nixlore.dev> <281258.patch.3eb1022a976d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281258#discussion_r1457187905
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -17,6 +17,8 @@
>  , moreutils
>  , cacert
>  , nodePackages
> +, speechd
> +, withTTS ? false

why not make this enabled by default? i'd imagine it's configurable in the app, no?

otherwise lgtm!
