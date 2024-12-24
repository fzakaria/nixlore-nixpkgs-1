From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnuradio3_8: remove
Date: Tue, 24 Dec 2024 08:28:46 +0000
Message-ID: <356976.rc1896536670@nixpkgs.nixlore.dev>
In-Reply-To: <356976.patch.9fb5c8cec93a@nixpkgs.nixlore.dev>
References: <356976@nixpkgs.nixlore.dev> <356976.patch.9fb5c8cec93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356976#discussion_r1896536670
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -173,7 +172,7 @@ let
>      gr-audio = {
>        runtime = []
>          ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib libjack2 ]
> -        ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreAudio ]
> +        ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk ]

```suggestion
```
