From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add stenv.cc.cc.lib to fix loading shared libraries: libstdc++.so.6
Date: Sun, 05 Nov 2023 06:43:35 +0000
Message-ID: <265275.rc1382516739@nixpkgs.nixlore.dev>
In-Reply-To: <265275.patch.17e7d86ec5b3@nixpkgs.nixlore.dev>
References: <265275@nixpkgs.nixlore.dev> <265275.patch.17e7d86ec5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265275#discussion_r1382516739
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
> @@ -24,13 +24,15 @@
> [...]
> +  version = "1.200.0";
>  
>    fullSrc = fetchFromGitHub {
>      owner = "windmill-labs";
>      repo = "windmill";
>      rev = "v${version}";
> -    hash = "sha256-IiCIiP5KYRw10aPlR40RPW0ynXq5itf0LLtpDtxCNE4=";
> +    # hash = "sha256-IiCIiP5KYRw10aPlR40RPW0ynXq5itf0LLtpDtxCNE4=";

do you need the commented lines ?
