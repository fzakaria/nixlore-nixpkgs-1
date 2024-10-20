From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: 2.12.2 -> 2.13.2
Date: Sun, 20 Oct 2024 18:19:38 +0000
Message-ID: <323882.rc1807917065@nixpkgs.nixlore.dev>
In-Reply-To: <323882.rc1807859723@nixpkgs.nixlore.dev>
References: <323882@nixpkgs.nixlore.dev> <323882.rc1807859723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323882#discussion_r1807917065
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/insulator2/default.nix b/pkgs/applications/misc/insulator2/default.nix
> @@ -20,50 +20,64 @@
> [...]
> +    cmake
>      pkg-config
>      perl
>      rustPlatform.cargoSetupHook
>      cargo
>      rustc
>      cargo-tauri.hook
> -    fixup_yarn_lock

yeah I started like this.
then https://github.com/NixOS/nixpkgs/commit/328e517888f2b56f05f93a11c74b4cabda8107c4 was merged and the build was not working.

So this is more a fix.
Thanks for fixing the title
