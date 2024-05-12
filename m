From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins.fifc: add required runtime dependencies, 0.1.1 -> 0.1.1-unstable-2024-04-07
Date: Sun, 12 May 2024 08:52:56 +0000
Message-ID: <310552.rc1597585165@nixpkgs.nixlore.dev>
In-Reply-To: <310552.rc1597303764@nixpkgs.nixlore.dev>
References: <310552@nixpkgs.nixlore.dev> <310552.rc1597303764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310552#discussion_r1597585165
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
> @@ -1,23 +1,37 @@
>  {
>    lib,
> +  pkgs,

Sorry, I don't understand what you mean. Did you try my suggestion?
