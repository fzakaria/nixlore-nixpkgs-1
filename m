From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: clean some manualPackages
Date: Sat, 01 Jun 2024 13:01:15 +0000
Message-ID: <316332.rc1623218597@nixpkgs.nixlore.dev>
In-Reply-To: <316332.rc1623216648@nixpkgs.nixlore.dev>
References: <316332@nixpkgs.nixlore.dev> <316332.rc1623216648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316332#discussion_r1623218597
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/youtube-dl/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/youtube-dl/default.nix
> @@ -15,8 +15,6 @@ trivialBuild {
>      sha256 = "sha256-Etl95rcoRACDPjcTPQqYK2L+w8OZbOrTrRT0JadMdH4=";
>    };
>  
> -  buildInputs = [ emacs ];
> -
>    meta = with lib; {

Removing `with lib` needs more work and can be done later.

Let's focus on `version` and `buildInputs` first.
