From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astal: move source to a separate package
Date: Tue, 11 Mar 2025 08:19:35 +0000
Message-ID: <377238.rc1988661518@nixpkgs.nixlore.dev>
In-Reply-To: <377238.rc1987576647@nixpkgs.nixlore.dev>
References: <377238@nixpkgs.nixlore.dev> <377238.rc1987576647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377238#discussion_r1988661518
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +(fetchFromGitHub {
> +  owner = "Aylur";
> +  repo = "astal";
> +  rev = "cac0fc63bfe098b26753db8262f5d95ac42b281b";
> +  hash = "sha256-kNtKWbQ+gMzmAF7KNSZ4Hb8/2cfSNoURCyRSB0nx2I4=";
> +}).overrideAttrs
> +  (old: rec {

Didn't know that overrideAttrs can have finalAttrs, fixed, thanks!
