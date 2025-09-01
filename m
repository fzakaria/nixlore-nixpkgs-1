From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwjs: 0.100.1 -> 0.102.1
Date: Mon, 01 Sep 2025 20:29:40 +0000
Message-ID: <424280.rc2314543916@nixpkgs.nixlore.dev>
In-Reply-To: <424280.rc2276569322@nixpkgs.nixlore.dev>
References: <424280@nixpkgs.nixlore.dev> <424280.rc2276569322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424280#discussion_r2314543916
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -108,7 +108,7 @@ stdenv.mkDerivation {
>            "sdk-ia32" = "sha256-8T3lyQi5tvXhThapng/l+wEbmXdUQBqPT7HHDBpEk5Y=";
>            "sdk-x64" = "sha256-nD1MYEm+4sq4MHkiOI46IgM6oDWpcyVWl3Yis0beEIg=";
>            "ia32" = "sha256-TfAw7+z/I3eYRn20DN0sR9moqD23UG7nvQbeXQDNDcg=";
> -          "x64" = "sha256-EqLESL4zVdBzFvhPgXfcIwSVNNBVIMy1SdCu6eNU96Q=";
> +          "x64" = "sha256-MuHWUqGc9WM0clgcdX/8BKJyaNVjMS9PUdPsGiQTpHg=";

I think it would be fine if we disabled the updates because I'm currently not in a position to write an update script for nwjs.
