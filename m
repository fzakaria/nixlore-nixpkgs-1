From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.10.1 -> 0.10.3
Date: Wed, 03 Jan 2024 04:32:18 +0000
Message-ID: <274180.rc1440067436@nixpkgs.nixlore.dev>
In-Reply-To: <274180.rc1439075187@nixpkgs.nixlore.dev>
References: <274180@nixpkgs.nixlore.dev> <274180.rc1439075187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274180#discussion_r1440067436
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -3,8 +3,7 @@
>  , fetchurl
>  , appimageTools
>  , makeWrapper
> -# graphs will not sync without matching upstream's major electron version
> -, electron_25
> +, electron

@hall Since you wrote the original comment, perhaps you can verify this for us?
