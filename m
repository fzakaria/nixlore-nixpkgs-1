From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.speechrecognition: add optional dependencies and devendor dependencies
Date: Fri, 16 Aug 2024 19:55:50 +0000
Message-ID: <334707.rc1720292038@nixpkgs.nixlore.dev>
In-Reply-To: <334707.patch.07544dd438da@nixpkgs.nixlore.dev>
References: <334707@nixpkgs.nixlore.dev> <334707.patch.07544dd438da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334707#discussion_r1720292038
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
> @@ -2,14 +2,20 @@
> [...]
> +  openai-whisper,
> +  openai,
> +  flac,
> +  pyaudio,
> +  google-cloud-speech,
> +  boto3,
> +  tensorflow,
> +  pocketsphinx,

Please keep the inputs alphabetically sorted with `lib` on the top.
