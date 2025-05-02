From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron-{bin,source,chromedriver}_36: init at 36.1.0
Date: Fri, 02 May 2025 11:01:01 +0000
Message-ID: <403291.rc2071450696@nixpkgs.nixlore.dev>
In-Reply-To: <403291.rc2070273477@nixpkgs.nixlore.dev>
References: <403291@nixpkgs.nixlore.dev> <403291.rc2070273477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403291#discussion_r2071450696
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -104,7 +104,9 @@ in
>        echo 'checkout_android = false' >> build/config/gclient_args.gni
>        echo 'checkout_android_prebuilts_build_tools = false' >> build/config/gclient_args.gni
>        echo 'checkout_android_native_support = false' >> build/config/gclient_args.gni
> +      echo 'checkout_glic_e2e_tests = false' >> build/config/gclient_args.gni

Good ideas. I added a conditional to avoid rebuilds.
