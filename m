From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gerrit: Drop dead hook to LFS plugin
Date: Tue, 15 Oct 2024 18:57:17 +0000
Message-ID: <347660.rc1801765127@nixpkgs.nixlore.dev>
In-Reply-To: <347660.rc1800538653@nixpkgs.nixlore.dev>
References: <347660@nixpkgs.nixlore.dev> <347660.rc1800538653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347660#discussion_r1801765127
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gerrit.nix b/nixos/tests/gerrit.nix
> @@ -25,11 +19,9 @@ in {
> [...]
>            jvmHeapLimit = "1g";
>  
> -          plugins = [ lfs ];
>            builtinPlugins = [ "hooks" "webhooks" ];
>            settings = {
>              gerrit.canonicalWebUrl = "http://server";
> -            lfs.plugin = "lfs";
>              plugins.allowRemoteAdmin = true;

Done
