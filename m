From: "eginhard" <eginhard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Unbreak tts
Date: Fri, 20 Dec 2024 10:03:24 +0000
Message-ID: <366756.rc1893732974@nixpkgs.nixlore.dev>
In-Reply-To: <366756.rc1893721534@nixpkgs.nixlore.dev>
References: <366756@nixpkgs.nixlore.dev> <366756.rc1893721534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366756#discussion_r1893732974
X-GitHub-Login: eginhard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts/package.nix b/pkgs/by-name/tt/tts/package.nix
> @@ -17,15 +17,15 @@ let
> [...]
> +  pname = "coqui-tts";
> +  version = "0.25.1";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
> -    owner = "coqui-ai";
> -    repo = "TTS";
> +    owner = "idiap";

Yes, we will continue to maintain it.
