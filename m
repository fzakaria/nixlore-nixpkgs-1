From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: add text-to-speech
Date: Thu, 18 Jan 2024 12:07:58 +0000
Message-ID: <281258.rc1457350749@nixpkgs.nixlore.dev>
In-Reply-To: <281258.rc1457187905@nixpkgs.nixlore.dev>
References: <281258@nixpkgs.nixlore.dev> <281258.rc1457187905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281258#discussion_r1457350749
X-GitHub-Login: pluiedev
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

> If it is enabled here by default, should I make a PR to so it is the same for the Discord package?

IMO, TTS, as an accessibility feature, should be enabled by default so that people don't have to hunt it down to enable it (which is made much harder if you actually rely on TTS to navigate the system, for example). People looking to "debloat" things by removing optional dependencies required for some part of the app to function can disable it manually.
