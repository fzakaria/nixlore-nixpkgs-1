From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcalcli: enable tests
Date: Sat, 24 Aug 2024 01:28:31 +0000
Message-ID: <336883.rc1729647987@nixpkgs.nixlore.dev>
In-Reply-To: <336883.patch.fcfb3a1106c3@nixpkgs.nixlore.dev>
References: <336883@nixpkgs.nixlore.dev> <336883.patch.fcfb3a1106c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336883#discussion_r1729647987
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcalcli/default.nix b/pkgs/applications/misc/gcalcli/default.nix
> @@ -8,9 +13,9 @@ buildPythonApplication rec {
> [...]
>    src = fetchFromGitHub {
> -    owner  = "insanum";
> -    repo   = pname;
> -    rev    = "v${version}";
> +    owner = "insanum";
> +    repo = pname;
> +    rev = "v${version}";
>      sha256 = "0s5fhcmz3n0dwh3vkqr4aigi59q43v03ch5jhh6v75149icwr0df";

Let's use `hash` instead.
