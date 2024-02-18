From: "ryze312" <ryze312@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ff2mpv-rust: 1.1.1 -> 1.1.3 + support for Chromium based browsers
Date: Sun, 18 Feb 2024 12:27:13 +0000
Message-ID: <288973.rc1493754677@nixpkgs.nixlore.dev>
In-Reply-To: <288973.rc1492977749@nixpkgs.nixlore.dev>
References: <288973@nixpkgs.nixlore.dev> <288973.rc1492977749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288973#discussion_r1493754677
X-GitHub-Login: ryze312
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

Looking at this, it seems the preferred way is to provide the `cargoHash` instead of `cargoLock` and then leave out `hash` from `src`. Did I get that correctly?
