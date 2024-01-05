From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.10.1 -> 0.10.3
Date: Fri, 05 Jan 2024 14:54:45 +0000
Message-ID: <274180.rc1442975239@nixpkgs.nixlore.dev>
In-Reply-To: <274180.rc1439075187@nixpkgs.nixlore.dev>
References: <274180@nixpkgs.nixlore.dev> <274180.rc1439075187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274180#discussion_r1442975239
X-GitHub-Login: wegank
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

Checked that upstream moved to Electron 27: https://github.com/logseq/logseq/commit/de13df47229656d9996c9e28c5323f1b064f86d1
