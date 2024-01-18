From: "Airradda" <Airradda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: add text-to-speech
Date: Thu, 18 Jan 2024 10:59:28 +0000
Message-ID: <281258.rc1457277424@nixpkgs.nixlore.dev>
In-Reply-To: <281258.rc1457187905@nixpkgs.nixlore.dev>
References: <281258@nixpkgs.nixlore.dev> <281258.rc1457187905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281258#discussion_r1457277424
X-GitHub-Login: Airradda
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

Simply because I was mirroring the Discord package and that's how it is [there](https://github.com/MathiasSven/nixpkgs/blob/92644bbe5baa0b3223123d9db0f119276993a25f/pkgs/applications/networking/instant-messengers/discord/linux.nix#L12). It is configurable in Discord, by disabling Accessibility->Text-to-Speech, and through Vencord, by not enabling the VCNarrator. 

If it is enabled here by default, should I make a PR to so it is the same for the Discord package?
