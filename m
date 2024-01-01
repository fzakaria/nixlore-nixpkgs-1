From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.10.1 -> 0.10.3
Date: Mon, 01 Jan 2024 19:30:54 +0000
Message-ID: <274180.rc1439075187@nixpkgs.nixlore.dev>
In-Reply-To: <274180.patch.733f8a37c554@nixpkgs.nixlore.dev>
References: <274180@nixpkgs.nixlore.dev> <274180.patch.733f8a37c554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274180#discussion_r1439075187
X-GitHub-Login: SuperSandro2000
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

Is the comment still correct? If so we should probably keep it and continue to track the major version.
