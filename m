From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: update cloudflare-go to 1.22.5
Date: Tue, 25 Mar 2025 05:02:50 +0000
Message-ID: <390807.rc2011314138@nixpkgs.nixlore.dev>
In-Reply-To: <390807.patch.434f2a0fd57e@nixpkgs.nixlore.dev>
References: <390807@nixpkgs.nixlore.dev> <390807.patch.434f2a0fd57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390807#discussion_r2011314138
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2080,12 +2080,12 @@ with pkgs;
> [...]
> -        version = "1.22.2-devel-cf";
> +        version = "1.22.5-devel-cf";
>          src = fetchFromGitHub {
>            owner = "cloudflare";
>            repo = "go";
> -          rev = "ec0a014545f180b0c74dfd687698657a9e86e310";
> -          sha256 = "sha256-oQQ9Jyh8TphZSCaHqaugTL7v0aeZjyOdVACz86I2KvU=";
> +          rev = "af19da5605ca11f85776ef7af3384a02a315a52b";

reference: https://github.com/cloudflare/cloudflared/blob/2025.2.1/.teamcity/install-cloudflare-go.sh
