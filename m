From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Mon, 05 Feb 2024 14:35:30 +0000
Message-ID: <278050.rc1478352610@nixpkgs.nixlore.dev>
In-Reply-To: <278050.rc1478333890@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev> <278050.rc1478333890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#discussion_r1478352610
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linenoise/default.nix b/pkgs/development/libraries/linenoise/default.nix
> @@ -1,29 +1,48 @@
> [...]
> +  version = "1.0-34-g93b2db9";
>  
>    src = fetchFromGitHub {
>      owner = "antirez";
>      repo = "linenoise";
> -    rev = "c894b9e59f02203dbe4e2be657572cf88c4230c3";
> -    sha256 = "0wasql7ph5g473zxhc2z47z3pjp42q0dsn4gpijwzbxawid71b4w";
> +    rev = "1.0-34-g93b2db9";

Thanks, this was a modification in an unrelated file that crept in via a rebase. Fixed now.
