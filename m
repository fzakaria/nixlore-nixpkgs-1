From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprsunset: 0-unstable-2024-10-08 -> 0.1.0
Date: Tue, 12 Nov 2024 14:29:19 +0000
Message-ID: <355440.rc1838203338@nixpkgs.nixlore.dev>
In-Reply-To: <355440.rc1838198575@nixpkgs.nixlore.dev>
References: <355440@nixpkgs.nixlore.dev> <355440.rc1838198575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355440#discussion_r1838203338
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprsunset/package.nix b/pkgs/by-name/hy/hyprsunset/package.nix
> @@ -10,16 +10,16 @@
> [...]
> +  version = "0.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "hyprwm";
>      repo = "hyprsunset";
> -    rev = "f535c1894d71d7639d19b52f5b72e1ac840c2512";
> +    rev = "refs/tags/v${finalAttrs.version}";
>      hash = "sha256-SVkcePzX9PAlWsPSGBaxiNFCouiQmGOezhMo0+zhDIQ=";

Well it happens to be that we were already on the latest release commit.
