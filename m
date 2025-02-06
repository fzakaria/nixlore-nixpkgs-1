From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Thu, 06 Feb 2025 16:17:12 +0000
Message-ID: <379731.rc1945021157@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc1944604616@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc1944604616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r1945021157
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix
> @@ -18,14 +18,14 @@
> [...]
>    python3,
>    shared-mime-info,
>    systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
>  }:
> -
>  stdenv.mkDerivation rec {
>    pname = "gcr";
>    version = "4.3.0";

Now that I think about it, it might not be worth the maintenance overhead in case it breaks. It's completely up to you, I don't mind adding it
