From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: use `elfutils` instead of abandoned `libelf`
Date: Wed, 03 Apr 2024 17:32:49 +0000
Message-ID: <301286.rc1550183407@nixpkgs.nixlore.dev>
In-Reply-To: <301286.rc1550160428@nixpkgs.nixlore.dev>
References: <301286@nixpkgs.nixlore.dev> <301286.rc1550160428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301286#discussion_r1550183407
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/suricata/default.nix b/pkgs/applications/networking/ids/suricata/default.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
>      jansson
>      libbpf
>      libcap_ng
> -    libelf
> +    elfutils

Sure, if you like.
