From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ps3-disc-dumper: 3.2.3 -> 4.2.5, .NET 6 -> 9
Date: Tue, 10 Dec 2024 18:43:09 +0000
Message-ID: <361506.rc1878639960@nixpkgs.nixlore.dev>
In-Reply-To: <361506.rc1878578420@nixpkgs.nixlore.dev>
References: <361506@nixpkgs.nixlore.dev> <361506.rc1878578420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361506#discussion_r1878639960
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
> @@ -1,26 +1,27 @@
> [...]
> +  version = "4.2.5";
>  
>    src = fetchFromGitHub {
>      owner = "13xforever";
>      repo = "ps3-disc-dumper";
> -    rev = "v${version}";
> -    sha256 = "sha256-m3TS9H6cbEAHn6PvYQDMzdKdnOnDSM4lxCTdHBCXLV4=";
> +    rev = "refs/tags/v${version}";

Oh, that's unfortunate, you can ignore this then
