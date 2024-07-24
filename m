From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_13.hook: disable progress output
Date: Wed, 24 Jul 2024 08:51:23 +0000
Message-ID: <329565.rc1689396702@nixpkgs.nixlore.dev>
In-Reply-To: <329565.patch.d118df3f8dc8@nixpkgs.nixlore.dev>
References: <329565@nixpkgs.nixlore.dev> <329565.patch.d118df3f8dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329565#discussion_r1689396702
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.13/hook.nix b/pkgs/development/compilers/zig/0.13/hook.nix
> @@ -18,6 +18,7 @@ makeSetupHook {
>      zig_default_flags = [
>        "-Dcpu=baseline"
>        "--release=safe"
> +      "--color off" # Turn off progress output

Is this a new feature in 0.13? There's a generic hook in https://github.com/jmbaur/nixpkgs/blob/zig-0.13-build-noprogress/pkgs/development/compilers/zig/hook.nix
