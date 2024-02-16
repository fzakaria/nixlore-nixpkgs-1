From: "eNV25" <eNV25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ff2mpv-rust: 1.1.1 -> 1.1.3 + support for Chromium based browsers
Date: Fri, 16 Feb 2024 20:55:41 +0000
Message-ID: <288973.rc1492977749@nixpkgs.nixlore.dev>
In-Reply-To: <288973.patch.a149965e9479@nixpkgs.nixlore.dev>
References: <288973@nixpkgs.nixlore.dev> <288973.patch.a149965e9479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288973#discussion_r1492977749
X-GitHub-Login: eNV25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ff2mpv-rust/package.nix b/pkgs/by-name/ff/ff2mpv-rust/package.nix
> @@ -3,35 +3,61 @@
> [...]
>      repo = "ff2mpv-rust";
>      rev = version;
> -    hash = "sha256-sofv5uRLNbMT+w+ZDGjtKqBjYJk+UDzUDQrOiWvl5Hs=";
> +    hash = "sha256-gk3MqoMCau6RTlttTLqFtlXhrYMOf89YFg8aAlh++9s=";
>    };
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;

@ryze312 Is this still needed? I thought you have the lockfile in your repo now.
