From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiiudownloader: init at 2.27
Date: Sun, 22 Oct 2023 15:54:04 +0000
Message-ID: <262581.rc1367928206@nixpkgs.nixlore.dev>
In-Reply-To: <262581.rc1367792255@nixpkgs.nixlore.dev>
References: <262581@nixpkgs.nixlore.dev> <262581.rc1367792255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262581#discussion_r1367928206
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiiudownloader/package.nix b/pkgs/by-name/wi/wiiudownloader/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +let
> +
> +  # https://github.com/Xpl0itU/WiiUDownloader/blob/main/grabTitles.py
> +  gtitles = fetchurl {
> +    url = "https://napi.nbg01.v10lator.de/db";
> +    hash = "sha256-neJnqAiKloZHlmzuW+h7+EcS+WYRr98dhfv3noCwDmI=";

Ah thanks I didn't realize this. I've changed the package to bundle the gtitles.c file. I'm unsure if this is the best approach though.
