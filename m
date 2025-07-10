From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer{,-bin}: 2025.607.0 -> 2025.710.0
Date: Thu, 10 Jul 2025 23:51:43 +0000
Message-ID: <424127.rc2199021680@nixpkgs.nixlore.dev>
In-Reply-To: <424127.rc2198611630@nixpkgs.nixlore.dev>
References: <424127@nixpkgs.nixlore.dev> <424127.rc2198611630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424127#discussion_r2199021680
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
> @@ -10,23 +10,23 @@
> [...]
>    pname = "osu-lazer-bin";
> -  version = "2025.607.0";
> +  version = "2025.710.0";
>  
>    src =
>      {
>        aarch64-darwin = fetchzip {
>          url = "https://github.com/ppy/osu/releases/download/${version}/osu.app.Apple.Silicon.zip";

I updated the URL format in the update scripts and the source built package but forgot about this, thanks for catching it :)
