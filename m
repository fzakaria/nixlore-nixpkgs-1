From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: 0.0.20230223 -> 0-unstable-2023-12-11; unbreak
Date: Tue, 08 Apr 2025 19:12:33 +0000
Message-ID: <396987.rc2033875157@nixpkgs.nixlore.dev>
In-Reply-To: <396987.patch.fc42896d3bd1@nixpkgs.nixlore.dev>
References: <396987@nixpkgs.nixlore.dev> <396987.patch.fc42896d3bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396987#discussion_r2033875157
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -2,25 +2,25 @@
> [...]
> +  # testers,
>    wireguard-go,
>  }:
>  
>  buildGoModule rec {
>    pname = "wireguard-go";
> -  version = "0.0.20230223";
> +  version = "0-unstable-2023-11-10";

Note: this commit has an author date of November, but was committed in December. Do we prefer a specific date?
